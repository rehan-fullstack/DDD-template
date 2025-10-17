package middleware

import (
	"context"

	"github.com/gin-gonic/gin"
)

func SetDefaultLanguage() gin.HandlerFunc {
	return func(c *gin.Context) {
		// Get the Accept-Language header, defaulting to "en" if not present
		lang := c.GetHeader("Accept-Language")
		if lang == "" {
			lang = "en" // Default language
		}

		// Optionally, you can add more logic here to validate and parse languages
		// For example, handling "en-US" or "en-GB" and falling back to "en".

		// Set language to context
		ctx := context.WithValue(c, "language", lang)

		c.Request = c.Request.WithContext(ctx)

		// Continue to the next handler
		c.Next()
	}
}
