package usecase

import (
	"aqary-backend-ddd/internal/common/errors"
	"aqary-backend-ddd/internal/company/dto"
	"aqary-backend-ddd/internal/company/repository"
	"aqary-backend-ddd/internal/company/service"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"aqary-backend-ddd/pkg/storage"
	"aqary-backend-ddd/pkg/utils"
	"fmt"
	"log"
	"mime/multipart"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
)

type CompanyUsecase interface {
	CreateCompany(ctx *gin.Context, req dto.CreateCompany, logo *multipart.FileHeader) error
}

type companyUsecase struct {
	addressService service.AddressService
	repo           repository.Repository
	pool           *pgxpool.Pool
	fileStorage    storage.FileStorage
}

// CreateCompany implements CompanyUsecase.
func (c *companyUsecase) CreateCompany(ctx *gin.Context, req dto.CreateCompany, logo *multipart.FileHeader) error {
	if req.CompanyName == "" {
		return errors.Validation("COMPANY_NAME_REQUIRED", "company.required.name", fmt.Errorf("error is here"))
	}
	_, err := c.addressService.CountryIsExist(ctx, req.Country)
	if err != nil {
		return errors.Validation("COMPANY_COUNTRY_REQUIRED", "company.required.country", err)
	}

	if logo == nil {
		return errors.Validation("COMPANY_LOGO", "company.required.logo", fmt.Errorf("logo is required"))
	}

	data, err := utils.MultipartToBytes(logo, 99999)
	if err != nil {
		return errors.Validation("COMPANY_LOGO", "company.logo.size", fmt.Errorf("logo must be 999999 bytes"))
	}

	url, err := c.fileStorage.UploadFile(ctx, logo.Filename, data)
	if err != nil {
		return err
	}

	log.Println(url)

	trxErr := sqlc.ExecuteTx(ctx, c.pool, func(q *sqlc.Queries) error {
		id, err := c.addressService.CreateAddress(ctx, q, 1, 1)
		if err != nil {
			return err
		}
		_, err = c.repo.CreateCompany(ctx, sqlc.CreateCompanyParams{
			RefNo:       "ad",
			CompanyName: req.CompanyName,
			AddressesID: *id,
			UsersID:     1,
		}, q)
		if err != nil {
			return err
		}
		return nil
	})

	if trxErr != nil {
		return trxErr
	}

	return nil
}

func NewCompanyUsecase(
	repo repository.Repository,
	addressService service.AddressService,
	pool *pgxpool.Pool,
	fileStorage storage.FileStorage,
) CompanyUsecase {
	return &companyUsecase{
		repo:           repo,
		addressService: addressService,
		pool:           pool,
		fileStorage:    fileStorage,
	}

}
