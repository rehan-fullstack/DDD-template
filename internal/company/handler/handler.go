package handler

import (
	"aqary-backend-ddd/internal/common/errors"
	"aqary-backend-ddd/internal/company/dto"
	"aqary-backend-ddd/internal/company/usecase"
	"net/http"

	"github.com/gin-gonic/gin"
)

type handler struct {
	uc usecase.CompanyUsecase
}

// CreateCompany implements Handler.
func (h *handler) CreateCompany(ctx *gin.Context) {
	var req dto.CreateCompany
	if err := ctx.ShouldBind(&req); err != nil {
		ctx.JSON(errors.ToHTTP(ctx.Request.Context(), err))
		return
	}

	logo, err := ctx.FormFile("logo")
	if err != nil {
		ctx.JSON(errors.ToHTTP(ctx.Request.Context(), errors.Validation("COMPANY_LOGO", "company.required.logo", err)))
		return
	}

	err = h.uc.CreateCompany(ctx, req, logo)
	if err != nil {
		ctx.JSON(errors.ToHTTP(ctx.Request.Context(), err))
		return
	}

	ctx.JSON(http.StatusOK, gin.H{"message": "ok"})
}

type Handler interface {
	CreateCompany(ctx *gin.Context)
}

func NewHandler(uc usecase.CompanyUsecase) Handler {
	return &handler{
		uc: uc,
	}
}
