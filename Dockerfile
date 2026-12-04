FROM ghcr.io/getzola/zola:v0.23.6 AS builder
COPY . /src
WORKDIR /src
RUN ["/zola", "build"]

FROM nginx:alpine
COPY --from=builder /src/public /usr/share/nginx/html
