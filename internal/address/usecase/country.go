package usecase

import (
	"aqary-backend-ddd/internal/address/dto"
	"aqary-backend-ddd/internal/address/repository"
	"aqary-backend-ddd/internal/common/errors"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"time"

	"context"

	"github.com/jackc/pgx/v5/pgtype"
	"github.com/jackc/pgx/v5/pgxpool"
)

type countryUsecase struct {
	repo repository.Repository
	pool *pgxpool.Pool
}

// CreateCountry implements CountryUsecase.
func (c *countryUsecase) CreateCountry(ctx context.Context, req dto.CreateCountryRequest) error {
	if req.Country == "" {
		return errors.Validation("COUNTRY_NAME_REQUIRED", "country.name.required", nil)
	}

	trxErr := sqlc.ExecuteTx(ctx, c.pool, func(q *sqlc.Queries) error {
		err := c.repo.Create(ctx, sqlc.CreateCountrySettingsParams{
			Country:     req.Country,
			CountryAr:   pgtype.Text{String: req.CountryAr, Valid: req.CountryAr != ""},
			Flag:        "test",
			CreatedAt:   time.Time{},
			UpdatedAt:   time.Time{},
			Alpha2Code:  pgtype.Text{String: req.Alpha2Code, Valid: req.Alpha2Code != ""},
			Alpha3Code:  pgtype.Text{String: req.Alpha3Code, Valid: req.Alpha3Code != ""},
			CountryCode: pgtype.Int8{Int64: req.CountryCode, Valid: req.CountryCode != 0},
			Name:        "",
			Status:      2,
			UpdatedBy:   0,
		}, q)

		if err != nil {
			if errors.IsType(err, errors.TypeConflict) {
				return errors.Conflict("COUNTRY_EXISTS", "country.name.exists", nil)
			}
			return err
		}

		return nil
	})

	if trxErr != nil {
		return trxErr
	}

	return nil
}

type CountryUsecase interface {
	CreateCountry(ctx context.Context, req dto.CreateCountryRequest) error
}

func NewCountryUsecase(repo repository.Repository, pool *pgxpool.Pool) CountryUsecase {
	return &countryUsecase{
		repo: repo,
		pool: pool,
	}
}
