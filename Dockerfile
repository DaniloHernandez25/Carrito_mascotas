FROM php:8.1-apache

# 1. Instalar extensiones de PHP necesarias para bases de datos
RUN docker-php-ext-install mysqli pdo pdo_mysql

# 2. Configurar Apache para usar la variable de entorno $PORT
# Esto es crítico para que Render pueda redirigir el tráfico correctamente
RUN sed -i 's/80/${PORT}/g' /etc/apache2/ports.conf \
    && sed -i 's/:80>/:${PORT}>/g' /etc/apache2/sites-available/000-default.conf

# 3. Copiar los archivos del proyecto al directorio del servidor
COPY . /var/www/html/

# 4. Ajustar permisos para que Apache pueda leer/escribir archivos
RUN chown -R www-data:www-data /var/www/html

# 5. Informar el puerto (aunque Render lo gestiona automáticamente, es buena práctica)
EXPOSE ${PORT}
