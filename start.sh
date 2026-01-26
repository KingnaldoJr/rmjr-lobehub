#!/bin/sh
cd /app || exit

# Sintaxe correta: comando primeiro, depois a porta
mcp-proxy --pass-environment --port 8081 --host 0.0.0.0 --stateless -- npx -y @notionhq/notion-mcp-server &

openresty -g 'daemon off;' &

PORT=3210 HOSTNAME=0.0.0.0 node server.js
