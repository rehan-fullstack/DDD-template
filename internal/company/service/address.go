package service

import (
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"context"
)

type AddressService interface {
	CountryIsExist(ctx context.Context, id int64) (bool, error)
	CreateAddress(ctx context.Context, q sqlc.Querier, country, state int64) (*int64, error)
}
