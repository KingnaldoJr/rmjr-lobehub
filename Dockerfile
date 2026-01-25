FROM lobehub/lobe-chat-database:latest AS lobechat
FROM nginx:alpine

RUN apk add --no-cache \
    nodejs \
    npm \
    supervisor \
    bash

# Create symlink for node as the app expects it at /bin/node
RUN ln -s /usr/bin/node /bin/node

COPY --from=lobechat /app /app

COPY nginx.conf /etc/nginx/nginx.conf
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

RUN mkdir -p /var/log/supervisor /var/log/nginx

RUN addgroup -g 1001 nodejs && \
    adduser -u 1001 -G nodejs -s /bin/sh -D nextjs && \
    chown -R nextjs:nodejs /app

EXPOSE 8080

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
