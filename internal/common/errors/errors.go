package errors

import (
	"aqary-backend-ddd/pkg/i18n"
	"context"
	"errors"
	"fmt"
	"net/http"
	"regexp"
)

type Type string

const (
	TypeValidation   Type = "validation"
	TypeNotFound     Type = "not_found"
	TypeConflict     Type = "conflict"
	TypeForbidden    Type = "forbidden"
	TypeInternal     Type = "internal"
	TypeUnauthorized Type = "unauthorized"
)

type AppError struct {
	Type       Type   `json:"-"`
	Code       string `json:"code"`              // short internal code (e.g. PROJECT_DUPLICATE)
	MessageKey string `json:"message"`           // i18n key (e.g. "project.name.duplicate")
	Details    any    `json:"details,omitempty"` // optional extra data (validation fields etc.)
	Err        error  `json:"-"`
}

func (e *AppError) Error() string {
	if e.Err != nil {
		return fmt.Sprintf("[%s] %s: %v", e.Type, e.Code, e.Err)
	}
	return fmt.Sprintf("[%s] %s", e.Type, e.Code)
}

func (e *AppError) Unwrap() error { return e.Err }

// === Constructors ===

// Validation — for invalid input or business rule violation
func Validation(code, key string, err error) *AppError {
	return &AppError{Type: TypeValidation, Code: code, MessageKey: key, Err: err, Details: err.Error()}
}

// NotFound — when entity not found
func NotFound(code, key string, err error) *AppError {
	return &AppError{Type: TypeNotFound, Code: code, MessageKey: key, Err: err}
}

// Conflict — for duplicates or state conflicts
func Conflict(code, key string, err error) *AppError {
	return &AppError{Type: TypeConflict, Code: code, MessageKey: key, Err: err}
}

// Forbidden — insufficient permissions
func Forbidden(code, key string, err error) *AppError {
	return &AppError{Type: TypeForbidden, Code: code, MessageKey: key, Err: err}
}

// Unauthorized — authentication failure
func Unauthorized(code, key string, err error) *AppError {
	return &AppError{Type: TypeUnauthorized, Code: code, MessageKey: key, Err: err}
}

// Internal — unexpected technical failure
func Internal(code, key string, err error) *AppError {
	return &AppError{Type: TypeInternal, Code: code, MessageKey: key, Err: err}
}

// === Helpers ===

// IsType checks the AppError type
func IsType(err error, t Type) bool {
	var e *AppError
	if errors.As(err, &e) {
		return e.Type == t
	}
	return false
}

// CodeOf returns the code if it’s an AppError
func CodeOf(err error) string {
	var e *AppError
	if errors.As(err, &e) {
		return e.Code
	}
	return ""
}

// FromPgx converts pgx errors into AppErrors (used in repositories)
var sqlStateRegex = regexp.MustCompile(`SQLSTATE (\d{5})`)

func FromPgx(err error) *AppError {
	if err == nil {
		return nil
	}

	if matches := sqlStateRegex.FindStringSubmatch(err.Error()); len(matches) == 2 {
		return mapPgError(matches[1], err)
	}

	return Internal("DB_UNKNOWN", "db.unknown", err)
}

func mapPgError(code string, err error) *AppError {
	switch code {
	case "23505":
		return Conflict("DB_UNIQUE_VIOLATION", "db.unique_violation", err)
	case "23503":
		return Conflict("DB_FOREIGN_KEY_VIOLATION", "db.foreign_key_violation", err)
	case "23514":
		return Validation("DB_CHECK_VIOLATION", "db.check_violation", err)
	default:
		return Internal("DB_ERROR", "db.internal_error", err)
	}
}

// ToHTTP converts AppError to HTTP status + JSON-safe struct
func ToHTTP(ctx context.Context, err error) (int, map[string]any) {
	var e *AppError
	if errors.As(err, &e) {
		status := map[Type]int{
			TypeValidation:   http.StatusBadRequest,
			TypeNotFound:     http.StatusNotFound,
			TypeConflict:     http.StatusConflict,
			TypeForbidden:    http.StatusForbidden,
			TypeUnauthorized: http.StatusUnauthorized,
			TypeInternal:     http.StatusInternalServerError,
		}[e.Type]

		return status, map[string]any{
			"error":   e.Code,
			"message": i18n.T(ctx, e.MessageKey), // localization key or plain message
			"details": e.Details,
		}
	}

	// fallback for non-AppErrors
	return http.StatusInternalServerError, map[string]any{
		"error":   "INTERNAL_SERVER_ERROR",
		"message": "internal.server_error",
	}
}
