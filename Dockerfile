FROM openresty/openresty:alpine
COPY nginx.conf /usr/local/openresty/nginx/conf/nginx.conf

FROM lobehub/lobe-chat-database:latest AS lobe
FROM openresty/openresty:alpine

RUN apk add --no-cache nodejs npm

COPY --from=lobe /app /app
COPY nginx.conf /usr/local/openresty/nginx/conf/nginx.conf
COPY start.sh /start.sh

RUN chmod +x /start.sh

WORKDIR /app

EXPOSE 8080

CMD ["/start.sh"]
