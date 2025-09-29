# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN adduser -D appuser
WORKDIR /app
COPY app/hello.sh /app/hello.sh
RUN chmod +x /app/hello.sh
USER appuser
ENTRYPOINT ["/app/hello.sh"]

