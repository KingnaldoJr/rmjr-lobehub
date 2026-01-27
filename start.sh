#!/bin/sh
cd /app || exit

npm install notion-mcp-server@2.0.0
mcp-proxy --pass-environment --port 8081 --host 0.0.0.0 --stateless -- npx -y @notionhq/notion-mcp-server &

PORT=3210 HOSTNAME=0.0.0.0 node server.js &

while ! nc -z 127.0.0.1 3210; do
  sleep 1
done

openresty -g 'daemon off;'
