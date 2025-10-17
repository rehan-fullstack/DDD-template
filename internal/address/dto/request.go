package dto

type CreateCountryRequest struct {
	Country     string `form:"country" binding:"required"`
	CountryAr   string `form:"country_ar"`
	Alpha2Code  string `form:"alpha2_code"`
	Alpha3Code  string `form:"alpha3_code"`
	CountryCode int64  `form:"country_code" binding:"required"`
	Status      *bool  `form:"status" binding:"required"`
}
