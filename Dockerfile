FROM nginx:stable-alpine

# Remove default config and copy your custom configuration
RUN rm /etc/nginx/conf.d/default.conf
COPY default.conf /etc/nginx/conf.d/default.conf

# Copy website assets
COPY ./html /usr/share/nginx/html

EXPOSE 80
