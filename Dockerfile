# syntax=docker/dockerfile:1
FROM golang:1.25.0 AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o parcel-app

FROM alpine:latest
WORKDIR /app
COPY --from=builder /app/parcel-app .
COPY tracker.db ./tracker.db
EXPOSE 8080
CMD ["./parcel-app"]

