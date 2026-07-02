#!/bin/sh
set -eu

: "${BACKEND_URL:=http://backend:8080}"

envsubst '${BACKEND_URL}' < /etc/nginx/templates/nginx.conf > /etc/nginx/conf.d/default.conf
exec nginx -g 'daemon off;'
