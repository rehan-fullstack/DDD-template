package repository

import (
	"aqary-backend-ddd/internal/common/errors"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"context"
)

type repository struct {
	querier sqlc.Querier
}

// CreateCompany implements Repository.
func (r *repository) CreateCompany(ctx context.Context, args sqlc.CreateCompanyParams, q sqlc.Querier) (*sqlc.CompanyTest, error) {
	if q == nil {
		q = r.querier
	}
	args.CompanyName = ""
	company, err := q.CreateCompany(ctx, args)
	if err != nil {
		return nil, errors.FromPgx(err)
	}
	return &company, nil
}

type Repository interface {
	CreateCompany(ctx context.Context, args sqlc.CreateCompanyParams, q sqlc.Querier) (*sqlc.CompanyTest, error)
}

func NewRepository(querier sqlc.Querier) Repository {
	return &repository{
		querier: querier,
	}
}
