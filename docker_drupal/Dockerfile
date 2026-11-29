FROM drupal:10-apache

RUN cp /var/www/html/sites/default/default.settings.php /var/www/html/sites/default/settings.php \
    && mkdir -p /var/www/html/sites/default/files \
    && chown -R www-data:www-data /var/www/html/sites/default

EXPOSE 80
