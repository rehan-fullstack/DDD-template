package handler

import (
	"aqary-backend-ddd/internal/address/dto"
	"aqary-backend-ddd/internal/address/usecase"
	"aqary-backend-ddd/internal/common/errors"
	"net/http"

	"github.com/gin-gonic/gin"
)

type addressHandler struct {
	uc usecase.AddressUsecase
}

// CreateCountry implements AddressHandler.
func (h *addressHandler) CreateCountry(ctx *gin.Context) {
	var req dto.CreateCountryRequest
	if err := ctx.ShouldBind(&req); err != nil {
		status, body := errors.ToHTTP(ctx.Request.Context(), err)
		ctx.JSON(status, body)
		return
	}

	err := h.uc.CreateCountry(ctx, req)
	if err != nil {
		status, body := errors.ToHTTP(ctx.Request.Context(), err)
		ctx.JSON(status, body)
		return
	}

	ctx.JSON(http.StatusOK, gin.H{"message": "ok"})

}

// CreateState implements AddressHandler.
func (h *addressHandler) CreateState(ctx *gin.Context) {
	var req dto.CreateCountryRequest
	if err := ctx.ShouldBind(&req); err != nil {
		status, body := errors.ToHTTP(ctx.Request.Context(), err)
		ctx.JSON(status, body)
		return
	}

	err := h.uc.CreateState(ctx, req)
	if err != nil {
		status, body := errors.ToHTTP(ctx.Request.Context(), err)
		ctx.JSON(status, body)
		return
	}

	ctx.JSON(http.StatusOK, gin.H{"message": "ok"})

}

type AddressHandler interface {
	CreateCountry(ctx *gin.Context)
	CreateState(ctx *gin.Context)
}

func NewAddressHandler(uc usecase.AddressUsecase) AddressHandler {
	return &addressHandler{
		uc: uc,
	}
}
