package routes

import (
	addressService "aqary-backend-ddd/internal/address/service"
	"aqary-backend-ddd/internal/company/handler"
	"aqary-backend-ddd/internal/company/repository"
	"aqary-backend-ddd/internal/company/usecase"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"aqary-backend-ddd/pkg/storage"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
)

func SetupCompanyRoutes(r *gin.Engine, querier sqlc.Querier, pool *pgxpool.Pool, fileStorage storage.FileStorage) {
	repo := repository.NewRepository(querier)
	addressService := addressService.NewAddressService(querier)
	uc := usecase.NewCompanyUsecase(repo, addressService, pool, fileStorage)
	handler := handler.NewHandler(uc)

	company := r.Group("/company")
	{
		company.POST("", handler.CreateCompany)
	}
}
