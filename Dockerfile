FROM php:8.0.0-apache
ARG DEBIAN_FRONTEND=noninteractive
RUN docker-php-ext-install mysqli 
#RUN apt update
#RUN apt install libzip-dev zlib1g-dev -y 
RUN rm -rf /var/lib/apt/lists/* 
#RUN docker-php-ext-install zip 
RUN a2enmod rewrite
# Install GD    
#RUN apt-get install -y libpng-dev && docker-php-ext-install gd

