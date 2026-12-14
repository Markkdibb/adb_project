
FROM php:8.2-apache

# Install PHP database extensions
RUN docker-php-ext-install mysqli pdo_mysql

# Enable Apache rewrite
RUN a2enmod rewrite

# Configure Apache to use Railway's port
RUN sed -i 's/Listen 80/Listen 8080/' /etc/apache2/ports.conf

RUN sed -i 's/:80>/:8080>/' /etc/apache2/sites-available/000-default.conf

# Copy project files
COPY . /var/www/html/

EXPOSE 8080
