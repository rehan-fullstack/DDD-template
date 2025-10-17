package service

import (
	"aqary-backend-ddd/internal/address/repository"
	"aqary-backend-ddd/internal/common/errors"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"context"

	"github.com/jackc/pgx/v5/pgtype"
)

type AddressService interface {
	CountryIsExist(ctx context.Context, id int64) (bool, error)
	CreateAddress(ctx context.Context, q sqlc.Querier, country, state int64) (*int64, error)
}

type addressService struct {
	repo repository.Repository
}

// CreateAddress implements AddressService.
func (a *addressService) CreateAddress(ctx context.Context, q sqlc.Querier, country int64, state int64) (*int64, error) {
	if country == 0 {
		return nil, errors.Validation("REQUIRED_ERROR", "country.id.required", nil)
	}

	address, err := a.repo.CreateAddress(ctx, sqlc.CreateAddressParams{
		CountriesID: pgtype.Int8{Int64: country, Valid: country != 0},
		StatesID:    pgtype.Int8{Int64: state, Valid: state != 0},
	}, q)
	if err != nil {
		return nil, err
	}

	return &address.ID, nil
}

// CountryIsExist implements AddressService.
func (a *addressService) CountryIsExist(ctx context.Context, id int64) (bool, error) {
	isExist, err := a.repo.CountryIsExist(ctx, id)
	if err != nil {
		if errors.IsType(err, errors.TypeNotFound) {
			return false, err
		}
		return false, err
	}
	return isExist, nil
}

func NewAddressService(querier sqlc.Querier) AddressService {
	return &addressService{
		repo: repository.NewRepository(querier),
	}
}
