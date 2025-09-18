FROM php:8.2-fpm-alpine

WORKDIR /var/www/html

RUN apk add --no-cache icu-dev

RUN docker-php-ext-install pdo pdo_mysql
RUN docker-php-ext-install exif
RUN docker-php-ext-install bcmath
RUN docker-php-ext-install intl

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/bin --filename=composer 
RUN apk add jpeg-dev libpng-dev \
 && docker-php-ext-configure gd --with-jpeg \
 && docker-php-ext-install -j$(nproc) gd

RUN apk add --no-cache \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    libwebp-dev \
    && docker-php-ext-configure gd \
        --with-freetype \
        --with-jpeg \
        --with-webp \
    && docker-php-ext-install gd
#RUN php artisan storage:link
#RUN apk add --update supervisor && rm  -rf /tmp/* /var/cache/apk/*
 
# COPY . /var/www/html

# # Copy existing application directory permissions
# COPY --chown=www-data:www-data . /var/www/html

# RUN apk add --update supervisor && rm  -rf /tmp/* /var/cache/apk/*
#RUN mkdir /var/log/supervisor/
#RUN echo '' > /var/log/supervisor/supervisord.log
#RUN echo '' > /var/log/supervisor/worker-queue.log
#RUN echo '' > /var/log/supervisor/worker-socket.log
#COPY supervisord.conf /etc/supervisor/supervisord.conf
#COPY laravel-worker.conf /etc/supervisor/conf.d/laravel-worker.conf
#COPY websockets.conf /etc/supervisor/conf.d/websockets.conf
#
#CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/supervisord.conf"]