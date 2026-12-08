
FROM golang:alpine AS builder

RUN apk add --no-cache git
RUN git clone --depth 1 https://github.com/kiwiirc/webircgateway.git /src

WORKDIR /src
RUN go build -o /webircgateway .

FROM alpine:latest

RUN apk add --no-cache ca-certificates
WORKDIR /app

COPY --from=builder /webircgateway /app/webircgateway
COPY config.conf /app/config.conf

EXPOSE 10000

CMD ["./webircgateway", "--config=/app/config.conf"]
