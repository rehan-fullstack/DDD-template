package storage

import (
	"bytes"
	"context"
	"strings"

	"github.com/Azure/azure-sdk-for-go/sdk/storage/azblob"
	"github.com/getsentry/sentry-go"
)

type AzureStorage struct {
	serviceClient *azblob.Client
}

func NewAzureStorage(connString string) (*AzureStorage, error) {
	serviceClient, err := azblob.NewClientFromConnectionString(connString, nil)
	if err != nil {
		sentry.CaptureException(err)
		return nil, err
	}
	return &AzureStorage{serviceClient: serviceClient}, nil
}

func (a *AzureStorage) UploadFile(ctx context.Context, blobName string, data []byte) (string, error) {
	_, err := a.serviceClient.UploadStream(ctx, "upload", blobName, bytes.NewReader(data), &azblob.UploadStreamOptions{
		BlockSize:   int64(1024 * 1024), // 1MB block size
		Concurrency: 3,
	})

	if err != nil {
		return "", err
	}

	var serviceFullURL = a.serviceClient.URL() + "upload/" + blobName
	return serviceFullURL, nil
}

func (a *AzureStorage) DeleteFile(ctx context.Context, url string) error {
	prefix := "https://aqarydashboard.blob.core.windows.net/upload/"

	trimmedURL := strings.TrimPrefix(url, prefix)
	_, er := a.serviceClient.DeleteBlob(context.Background(), "upload", trimmedURL, nil)

	if er != nil {
		return er
	}

	return nil
}

func (a *AzureStorage) DeleteMultipleFile(ctx context.Context, urls []string) error {
	for _, url := range urls {
		err := a.DeleteFile(ctx, url)
		if err != nil {
			return err
		}
	}
	return nil
}
