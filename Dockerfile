
FROM golang:1.20-alpine3.20 AS builder

RUN apk add --no-cache git make build-base

RUN git clone --depth 1 --branch master https://github.com/syzhthsh-gif/webircgateway-fchat.git /src

WORKDIR /src

RUN CGO_ENABLED=1 make build-all

FROM alpine:3.20

RUN apk add --no-cache ca-certificates

WORKDIR /app

COPY --from=builder /src/webircgateway /app/webircgateway
COPY --from=builder /src/plugins/fchat.so /app/plugins/fchat.so
COPY config.conf /app/config.conf

EXPOSE 10000

CMD ["./webircgateway", "--config=/app/config.conf"]

