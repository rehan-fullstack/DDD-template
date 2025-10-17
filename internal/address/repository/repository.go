package repository

import "aqary-backend-ddd/pkg/db/sqlc/sqlc"

type Repository interface {
	CountryRepo
	AddressRepo
}

type repository struct {
	CountryRepo
	AddressRepo
}

func NewRepository(querier sqlc.Querier) Repository {
	return &repository{
		CountryRepo: NewCountryRepo(querier),
		AddressRepo: NewAddressRepo(querier),
	}
}
