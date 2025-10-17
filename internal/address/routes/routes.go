package routes

import (
	"aqary-backend-ddd/internal/address/handler"
	"aqary-backend-ddd/internal/address/repository"
	"aqary-backend-ddd/internal/address/usecase"
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
)

func SetupAddressRoutes(r *gin.Engine, querier sqlc.Querier, pool *pgxpool.Pool) {
	repo := repository.NewRepository(querier)
	uc := usecase.NewAddressUsecase(repo, pool)
	handler := handler.NewAddressHandler(uc)

	country := r.Group("/country")
	{
		country.POST("", handler.CreateCountry)
	}

	state := r.Group("/state")
	{
		state.POST("", handler.CreateState)
	}

}
