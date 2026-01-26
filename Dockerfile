FROM openresty/openresty:alpine
COPY nginx.conf /usr/local/openresty/nginx/conf/nginx.conf

FROM lobehub/lobe-chat-database:latest AS lobe
FROM openresty/openresty:alpine

RUN apk add --no-cache nodejs npm python3 py3-pip netcat-openbsd
RUN pip3 install mcp-proxy --break-system-packages

COPY --from=lobe /app /app
COPY nginx.conf /usr/local/openresty/nginx/conf/nginx.conf
COPY start.sh /start.sh

RUN chmod +x /start.sh

WORKDIR /app

EXPOSE 8080
EXPOSE 8081

CMD ["/start.sh"]
