#!/bin/sh
# Runs at container start (nginx image runs /docker-entrypoint.d/*.sh).
# Fills the page with the ConfigMap/Secret values from the pod's environment.
: "${APP_TITLE:=Cats vs Dogs}"
: "${APP_ENV:=not set}"
: "${LOG_LEVEL:=not set}"
: "${DB_USER:=not set}"
: "${DB_PASSWORD:=not set}"
export APP_TITLE APP_ENV LOG_LEVEL DB_USER DB_PASSWORD

envsubst '${APP_TITLE} ${APP_ENV} ${LOG_LEVEL} ${DB_USER} ${DB_PASSWORD}' \
  < /opt/index.html.template \
  > /usr/share/nginx/html/index.html
