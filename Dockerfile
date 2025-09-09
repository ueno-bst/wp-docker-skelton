FROM wordpress:6.8.2-php8.3-apache

ARG DOCKER_UID=33
ARG DOCKER_GID=33

COPY --from=wordpress:cli /usr/local/bin/wp /usr/local/bin/wp

RUN groupmod -g ${DOCKER_GID} www-data \
    && usermod -u ${DOCKER_UID} www-data \
    && chown www-data:www-data -R /var/www/html

RUN apt update \
    && apt install less sudo \
    && apt clean all \

RUN mkdir /var/www/.wp-cli \
    && chmod a+w /var/www/.wp-cli \
    && chown www-data:www-data /var/www/.wp-cli
