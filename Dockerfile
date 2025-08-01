FROM wordpress:6.8-php8.4-apache

ARG DOCKER_UID=33
ARG DOCKER_GID=33

RUN groupmod -g ${DOCKER_GID} www-data \
    && usermod -u ${DOCKER_UID} www-data \
    && chown www-data:www-data -R /var/www/html