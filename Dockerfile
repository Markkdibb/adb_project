
FROM php:8.2-apache

RUN docker-php-ext-install mysqli pdo_mysql

RUN a2enmod rewrite

RUN sed -i 's/Listen 80/Listen 8080/' /etc/apache2/ports.conf

RUN sed -i 's/:80>/:8080>/' /etc/apache2/sites-available/000-default.conf

COPY . /var/www/html/

EXPOSE 8080
