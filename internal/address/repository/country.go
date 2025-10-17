package repository

import (
	"aqary-backend-ddd/internal/common/errors"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"context"
)

type countryRepo struct {
	querier sqlc.Querier
}

// CountryIsExist implements CountryRepo.
func (c *countryRepo) CountryIsExist(ctx context.Context, id int64) (bool, error) {
	isExist, err := c.querier.CountryIsExist(ctx, id)
	if err != nil {
		return false, errors.FromPgx(err)
	}
	return isExist, nil
}

// Create implements CountryRepo.
func (c *countryRepo) Create(ctx context.Context, arg sqlc.CreateCountrySettingsParams, q sqlc.Querier) error {
	if q == nil {
		q = c.querier
	}

	err := q.CreateCountrySettings(ctx, arg)
	if err != nil {
		return errors.FromPgx(err)
	}

	return nil
}

type CountryRepo interface {
	Create(ctx context.Context, arg sqlc.CreateCountrySettingsParams, q sqlc.Querier) error
	CountryIsExist(ctx context.Context, id int64) (bool, error)
}

func NewCountryRepo(querier sqlc.Querier) CountryRepo {
	return &countryRepo{
		querier: querier,
	}
}
