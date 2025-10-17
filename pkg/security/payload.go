package security

import (
	"errors"
	"time"

	"github.com/gofrs/uuid"
)

type Payload struct {
	ID        uuid.UUID `json:"id"`
	Username  string    `json:"username"`
	IssuedAt  time.Time `json:"issued_at"`
	ExpiredAt time.Time `json:"expired_at"`
}

type PayloadFront struct {
	ID        uuid.UUID `json:"id"`
	Username  string    `json:"username"`
	UserId    int64     `json:"user_id"`
	CompanyId int64     `json:"company_id"`
	IssuedAt  time.Time `json:"issued_at"`
	ExpiredAt time.Time `json:"expired_at"`
}

type PayloadForClient struct {
	ID        uuid.UUID `json:"id"`
	IssuedAt  time.Time `json:"issued_at"`
	ExpiredAt time.Time `json:"expired_at"`
}

// will be used for different microservices
func NewPayloadForClient(duration time.Duration) (*PayloadForClient, error) {

	tokenID, err := uuid.NewV7()
	if err != nil {
		return nil, err
	}

	payload := &PayloadForClient{
		ID:        tokenID,
		IssuedAt:  time.Now(),
		ExpiredAt: time.Now().Add(duration),
	}

	return payload, nil
}

// will be used for different microservices
func (payload *PayloadForClient) Valid() error {
	if time.Now().After(payload.ExpiredAt) {
		return errors.New("token has expired")
	}
	return nil
}

func NewPayload(username string, duration time.Duration) (*Payload, error) {

	tokenID, err := uuid.NewV7()
	if err != nil {
		return nil, err
	}

	payload := &Payload{
		ID:        tokenID,
		Username:  username,
		IssuedAt:  time.Now(),
		ExpiredAt: time.Now().Add(duration),
	}

	return payload, nil
}

func (payload *Payload) Valid() error {
	if time.Now().After(payload.ExpiredAt) {
		return errors.New("token has expired")
	}

	return nil
}

func NewPayloadFront(username string, duration time.Duration, userId int64, companyId int64) (*PayloadFront, error) {

	tokenID, err := uuid.NewV7()
	if err != nil {
		return nil, err
	}

	payload := &PayloadFront{
		ID:        tokenID,
		Username:  username,
		UserId:    userId,
		CompanyId: companyId,
		IssuedAt:  time.Now(),
		ExpiredAt: time.Now().Add(duration),
	}

	return payload, nil
}

func (payload *PayloadFront) ValidFront() error {
	if time.Now().After(payload.ExpiredAt) {
		return errors.New("token has expired")
	}
	return nil
}
