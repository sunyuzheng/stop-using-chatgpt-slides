FROM nginx:alpine

# Copy slide content
COPY index.html /usr/share/nginx/html/index.html

# Copy nginx config template (uses envsubst for PORT)
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

EXPOSE 8000

# Use shell form so ${PORT} expands correctly at runtime
CMD sh -c "envsubst '\$PORT' < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"
