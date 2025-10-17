package utils

import (
	"fmt"
	"io"
	"mime/multipart"
)

func MultipartToBytes(fh *multipart.FileHeader, maxSize int64) ([]byte, error) {
	file, err := fh.Open()
	if err != nil {
		return nil, fmt.Errorf("failed to open file: %w", err)
	}
	defer file.Close()

	limitedReader := io.LimitReader(file, maxSize+1)
	data, err := io.ReadAll(limitedReader)
	if err != nil {
		return nil, fmt.Errorf("failed to read file: %w", err)
	}

	if int64(len(data)) > maxSize {
		return nil, fmt.Errorf("file too large (max %d bytes)", maxSize)
	}

	return data, nil
}

func Ternary[T any](cond bool, a, b T) T {
	if cond {
		return a
	}
	return b
}
