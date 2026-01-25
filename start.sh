#!/bin/sh
cd /app
PORT=3210 HOSTNAME=0.0.0.0 node server.js &
sleep 5
/usr/local/openresty/bin/openresty -g "daemon off;"
