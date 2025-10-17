package security

import "time"

type Maker interface {
	CreateToken(username string, duration time.Duration) (string, error)
	VerifyToken(token string) (*Payload, error)

	CreateTokenFrontend(username string, duration time.Duration, userId int64, companyId int64) (string, error)
	VerifyTokenFrontend(token string) (*PayloadFront, error)

	CreateTokenForClient(duration time.Duration) (string, error)
	VerifyTokenForClient(token string) (*PayloadForClient, error)
}
