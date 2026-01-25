ARG MODE=dev
ARG PUBLIC_DOMAIN_NAME

FROM nginx:alpine-slim

ARG MODE
ARG PUBLIC_DOMAIN_NAME

RUN mkdir -p /www/static && \
    rm /etc/nginx/conf.d/default.conf

COPY docker_management/nginx/dev.nginx.conf /etc/nginx/conf.d/dev.nginx.conf
COPY docker_management/nginx/prod.nginx.conf /etc/nginx/conf.d/prod.nginx.conf

RUN if [ "$MODE" = "prod" ]; then \
      apk update && \
      apk add perl && \
      cp /etc/nginx/conf.d/prod.nginx.conf /etc/nginx/conf.d/default.conf && \
      in="my.domain" out="$PUBLIC_DOMAIN_NAME" perl -pi -e 's/\Q$ENV{"in"}/$ENV{"out"}/g' /etc/nginx/conf.d/default.conf; \
    else \
      cp /etc/nginx/conf.d/dev.nginx.conf /etc/nginx/conf.d/default.conf; \
    fi && \
    rm /etc/nginx/conf.d/dev.nginx.conf /etc/nginx/conf.d/prod.nginx.conf

WORKDIR /www
