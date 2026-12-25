# Plain Alpine rather than the nginx image: that one EXPOSEs port 80, which
# would change Dokku's default 80/443 -> 5000 port mapping.
FROM alpine:3.22
RUN apk add --no-cache nginx
COPY nginx.conf /etc/nginx/nginx.conf
COPY index.html *.exe *.msi *.zip *.sha256 /srv/www/
CMD ["nginx", "-g", "daemon off;"]
