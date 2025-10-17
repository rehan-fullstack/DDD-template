package dto

type CreateCompany struct {
	CompanyName string `form:"company_name"`
	Country     int64  `form:"country"`
	State       int64  `form:"state"`
}
