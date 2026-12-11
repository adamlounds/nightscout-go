GO ?= go

.PHONY: server test

server:
	$(GO) build -o server ./cmd/server

test:
	$(GO) test -cover -coverprofile=coverage.out -v ./...
	$(GO) tool cover -html=coverage.out -o cover.html
	rm coverage.out
