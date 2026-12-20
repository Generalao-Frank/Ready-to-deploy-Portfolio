
FROM wordpress:latest

# Copy the Customize Portfolio theme
COPY --chown=www-data:www-data wp-content/themes/Customize_Portfolio/ /usr/src/wordpress/wp-content/themes/Customize_Portfolio/

# Set WordPress theme permissions
RUN chown -R www-data:www-data /usr/src/wordpress/wp-content/themes/Customize_Portfolio

# Set www-data as the web server user
USER www-data
