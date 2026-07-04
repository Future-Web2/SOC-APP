# Serves the static preview site (for Railway / any container host).
FROM nginx:1.27-alpine
ENV PORT=80
COPY index.html /usr/share/nginx/html/index.html
# nginx official image runs envsubst on templates; $PORT is provided by Railway.
RUN printf 'server { listen ${PORT}; root /usr/share/nginx/html; index index.html; }\n' \
    > /etc/nginx/templates/default.conf.template
EXPOSE 80
