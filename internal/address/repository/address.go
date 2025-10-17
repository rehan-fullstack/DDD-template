package repository

import (
	"aqary-backend-ddd/internal/common/errors"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"context"
)

type addressRepo struct {
	querier sqlc.Querier
}

// CreateAddress implements AddressRepo.
func (c *addressRepo) CreateAddress(ctx context.Context, arg sqlc.CreateAddressParams, q sqlc.Querier) (*sqlc.Address, error) {
	if q == nil {
		q = c.querier
	}

	address, err := q.CreateAddress(ctx, arg)
	if err != nil {
		return nil, errors.FromPgx(err)
	}

	return &address, nil
}

type AddressRepo interface {
	CreateAddress(ctx context.Context, arg sqlc.CreateAddressParams, q sqlc.Querier) (*sqlc.Address, error)
}

func NewAddressRepo(querier sqlc.Querier) AddressRepo {
	return &addressRepo{
		querier: querier,
	}
}
