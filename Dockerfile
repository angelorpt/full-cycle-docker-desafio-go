FROM golang:1.25.6-alpine AS builder

WORKDIR /app

COPY ./hello-world.go .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -a -installsuffix cgo \
    -ldflags="-w -s" \
    -o hello-world hello-world.go

ENTRYPOINT [ "./hello-world" ]

FROM scratch AS runner

WORKDIR /app

COPY --from=builder /app/hello-world .

ENTRYPOINT [ "./hello-world" ]
