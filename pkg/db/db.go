package db

import (
	"aqary-backend-ddd/config"
	"context"
	"fmt"
	"log"

	"github.com/jackc/pgx/v5/pgxpool"
)

// ConnectToDb establishes a connection to the database and returns both the pool and the URL
func ConnectToDb() (*pgxpool.Pool, string, error) {
	dbURL := config.AppConfig.DockerDbAddress

	fmt.Println(dbURL)
	pool, err := pgxpool.New(context.Background(), dbURL)
	if err != nil {
		return nil, "", fmt.Errorf("failed to connect to database: %w", err)
	}

	// Check if the connection is alive
	err = pool.Ping(context.Background())
	if err != nil {
		return nil, "", fmt.Errorf("failed to connect to database: %w", err)
	}

	log.Printf("Successfully connected to database: %s", dbURL)
	return pool, dbURL, nil
}
