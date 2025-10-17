package middleware

import (
	"aqary-backend-ddd/pkg/db/sqlc/sqlc"
	"aqary-backend-ddd/pkg/security"
	"context"

	"errors"
	"fmt"
	"net/http"
	"strings"
	"time"

	"github.com/gin-gonic/gin"
)

func ErrorResponse(err error) gin.H {
	return gin.H{"error": err.Error()}

}

type AuthMiddlewareOption func(*authMiddlewareConfig)

type authMiddlewareConfig struct {
	store sqlc.Store
}

func WithStore(store sqlc.Store) AuthMiddlewareOption {
	return func(cfg *authMiddlewareConfig) {
		cfg.store = store
	}
}

var (
	authorizationHeaderKey  = "authorization"
	authorizationTypeBearer = "bearer"
	AuthorizationPayloadKey = "authorization_payload"
	TestUser                = "dreamer"
	AuthurizationHeader     = ""
	HeaderNotProvidedError  = "authorization header is not provided"
	ClientDataKey           = "ClientData"
)

func AuthMiddleware(tokenMaker security.Maker, opts ...AuthMiddlewareOption) gin.HandlerFunc {
	cfg := &authMiddlewareConfig{}

	// Apply all options
	for _, opt := range opts {
		opt(cfg)
	}

	return func(c *gin.Context) {
		AuthurizationHeader = c.GetHeader(authorizationHeaderKey)

		if len(AuthurizationHeader) == 0 {
			err := errors.New("authorization header is not provided")
			IncrementClientErrorCounter(err.Error())
			c.AbortWithStatusJSON(http.StatusUnauthorized, ErrorResponse(err))
			return
		}
		fields := strings.Fields(AuthurizationHeader)
		if len(fields) < 2 {
			err := errors.New("invalid authurization header")
			IncrementClientErrorCounter(err.Error())
			c.AbortWithStatusJSON(http.StatusBadRequest, ErrorResponse(err))
			return
		}
		authorizationType := strings.ToLower(fields[0])
		if authorizationType != authorizationTypeBearer {
			err := fmt.Errorf("unsupported authorization type %s", authorizationType)
			IncrementClientErrorCounter(err.Error())
			c.AbortWithStatusJSON(http.StatusUnauthorized, ErrorResponse(err))
			return
		}
		accessToken := fields[1]

		payload, err := tokenMaker.VerifyToken(accessToken)
		if err != nil {
			IncrementClientErrorCounter(err.Error())
			c.AbortWithStatusJSON(http.StatusUnauthorized, ErrorResponse(err))
			return
		}

		// check if user is also inactive or deleted
		if cfg.store != nil {
			// _, err := cfg.store.GetActiveUserByName(c, payload.Username)
			// if err != nil {
			// 	IncrementClientErrorCounter(err.Error())
			// 	err := errors.New("Invalid or inactive user.")
			// 	c.AbortWithStatusJSON(http.StatusUnauthorized, ErrorResponse(err))
			// 	return
			// }
		}

		c.Set(AuthorizationPayloadKey, payload)
		c.Next()
	}
}

func AuthMiddlewareForGraph(tokenMaker security.Maker) gin.HandlerFunc {
	return func(c *gin.Context) {
		AuthurizationHeader = c.GetHeader(authorizationHeaderKey)

		if len(AuthurizationHeader) == 0 {
			err := errors.New(HeaderNotProvidedError)
			IncrementClientErrorCounter(err.Error())
			c.Next()
		} else {
			fields := strings.Fields(AuthurizationHeader)
			if len(fields) != 0 {
				if len(fields) < 2 {
					err := errors.New("invalid authurization header")
					IncrementClientErrorCounter(err.Error())
				}
				authorizationType := strings.ToLower(fields[0])
				if authorizationType != authorizationTypeBearer {
					err := fmt.Errorf("unsupported authorization type %s", authorizationType)
					IncrementClientErrorCounter(err.Error())
				}

				accessToken := fields[1]
				payload, err := tokenMaker.VerifyToken(accessToken)
				if err != nil {
					IncrementClientErrorCounter(err.Error())
					c.AbortWithStatusJSON(http.StatusInternalServerError, ErrorResponse(err))
					return
				}
				c.Set(AuthorizationPayloadKey, payload)
				c.Next()
			} else {
				c.Next()
			}

		}

	}
}

// will be used for microservices
func AuthMiddlewareForClient(tokenMaker security.Maker) gin.HandlerFunc {
	return func(c *gin.Context) {
		AuthurizationHeader = c.GetHeader(authorizationHeaderKey)

		if len(AuthurizationHeader) == 0 {
			err := errors.New(HeaderNotProvidedError)
			IncrementClientErrorCounter(err.Error())
			c.Next()
		} else {
			fields := strings.Fields(AuthurizationHeader)
			if len(fields) != 0 {
				if len(fields) < 2 {
					err := errors.New("invalid authurization header")
					IncrementClientErrorCounter(err.Error())
				}
				authorizationType := strings.ToLower(fields[0])
				if authorizationType != authorizationTypeBearer {
					err := fmt.Errorf("unsupported authorization type %s", authorizationType)
					IncrementClientErrorCounter(err.Error())
				}

				accessToken := fields[1]
				payload, err := tokenMaker.VerifyTokenForClient(accessToken)
				if err != nil {
					IncrementClientErrorCounter(err.Error())
					c.AbortWithStatusJSON(http.StatusInternalServerError, ErrorResponse(err))
					return
				}

				c.Set(AuthorizationPayloadKey, payload)
				c.Next()
			} else {
				c.Next()
			}

		}
	}
}

func TimeoutMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		//!
		ctx, cancel := context.WithTimeout(c.Request.Context(), 5*time.Second)
		defer cancel()
		c.Request = c.Request.WithContext(ctx)
		c.Next()
		if ctx.Err() != nil || ctx.Err() == context.DeadlineExceeded {
			c.AbortWithStatusJSON(http.StatusRequestTimeout, ErrorResponse(ctx.Err()))
		}
	}
}
