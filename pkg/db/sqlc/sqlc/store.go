package sqlc

import (
	"context"
	"fmt"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
	"go.uber.org/zap"
)

// Store interface defines the contract for database operations
type Store interface {
	Querier
}

type SQLStore struct {
	*Queries
	connPool *pgxpool.Pool
	logger   *zap.Logger
}

// NewStore creates a new Store instance
func NewStore(databaseURL string, logger *zap.Logger) (Store, error) {
	config, err := pgxpool.ParseConfig(databaseURL)
	if err != nil {
		return nil, fmt.Errorf("parsing database URL: %w", err)
	}

	// Optimize connection pool settings
	config.MaxConns = 100
	config.MaxConnLifetime = time.Hour
	config.MaxConnIdleTime = 30 * time.Minute
	config.ConnConfig.ConnectTimeout = 5 * time.Second

	// // Set up logging
	// config.ConnConfig.Tracer = &tracerLogger{
	// 	logger: logger,
	// }

	pool, err := pgxpool.NewWithConfig(context.Background(), config)
	if err != nil {
		return nil, fmt.Errorf("creating connection pool: %w", err)
	}

	return &SQLStore{
		Queries:  New(pool),
		connPool: pool,
		logger:   logger,
	}, nil
}

// tracerLogger implements pgx.QueryTracer interface
type tracerLogger struct {
	logger *zap.Logger
}

func (tl *tracerLogger) TraceQueryStart(ctx context.Context, conn *pgx.Conn, data pgx.TraceQueryStartData) context.Context {
	tl.logger.Info("Query started",
		zap.String("query", data.SQL),
		zap.Any("args", data.Args),
	)
	return ctx
}

func (tl *tracerLogger) TraceQueryEnd(ctx context.Context, conn *pgx.Conn, data pgx.TraceQueryEndData) {
	if data.Err != nil {
		tl.logger.Error("Query failed",
			zap.Error(data.Err),
		)
	} else {
		tl.logger.Info("Query completed",
			zap.Int64("rows_affected", data.CommandTag.RowsAffected()),
		)
	}
}

func ExecuteTx(ctx context.Context, pool *pgxpool.Pool, fn func(q *Queries) error) error {
	ctx, cancel := context.WithTimeout(ctx, 5*time.Second)
	defer cancel()

	errChan := make(chan error, 1)
	go func() {
		errChan <- ExecuteTxWithTimeout(ctx, pool, fn)
	}()

	select {
	case err := <-errChan:
		return err
	case <-ctx.Done():
		return fmt.Errorf("transaction timed out after %v: %v", 3*time.Second, ctx.Err())
	}
}

func ExecuteTxWithTimeout(ctx context.Context, pool *pgxpool.Pool, fn func(q *Queries) error) error {

	tx, err := pool.Begin(ctx)
	if err != nil {
		return fmt.Errorf("beginning transaction: %w", err)
	}

	q := New(tx)

	err = fn(q)
	if err != nil {
		if rbErr := tx.Rollback(ctx); rbErr != nil {
			return fmt.Errorf("tx err: %v, rb err: %v", err, rbErr)
		}
		return err
	}

	return tx.Commit(ctx)
}

func New2(db DBTX) Querier {
	return &Queries{db: db}
}
