package usecase

import (
	"aqary-backend-ddd/internal/address/repository"

	"github.com/jackc/pgx/v5/pgxpool"
)

type AddressUsecase interface {
	CountryUsecase
	StateUsecase
}

type addressUsecase struct {
	CountryUsecase
	StateUsecase
}

func NewAddressUsecase(repo repository.Repository, pool *pgxpool.Pool) AddressUsecase {
	return &addressUsecase{
		CountryUsecase: NewCountryUsecase(repo, pool),
		StateUsecase:   NewStateUsecase(repo, pool),
	}
}
