FROM golang:alpine AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -ldflags="-s -w" -o /out/whoami .

FROM alpine:latest
COPY --from=build /out/whoami /app/whoami
EXPOSE 80
ENTRYPOINT ["/app/whoami"]