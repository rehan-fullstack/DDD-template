package storage

import "context"

type FileStorage interface {
	UploadFile(ctx context.Context, blobName string, data []byte) (string, error)
	DeleteFile(ctx context.Context, url string) error
	DeleteMultipleFile(ctx context.Context, urls []string) error
}
