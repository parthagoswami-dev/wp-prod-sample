FROM wordpress:php8.2-apache

# Copy only your custom themes and plugins into the image.
# On first boot, WordPress's built-in entrypoint seeds /var/www/html automatically.
COPY --chown=www-data:www-data wp-content/themes/ /usr/src/wordpress/wp-content/themes/
COPY --chown=www-data:www-data wp-content/plugins/ /usr/src/wordpress/wp-content/plugins/