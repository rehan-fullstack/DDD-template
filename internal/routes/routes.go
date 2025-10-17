package routes

import (
	address "aqary-backend-ddd/internal/address/routes"
	company "aqary-backend-ddd/internal/company/routes"

	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"aqary-backend-ddd/pkg/storage"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
)

func RegisterAllRoutes(r *gin.Engine, querier sqlc.Querier, pool *pgxpool.Pool, fileStorage storage.FileStorage) {
	address.SetupAddressRoutes(r, querier, pool)
	company.SetupCompanyRoutes(r, querier, pool, fileStorage)
}
