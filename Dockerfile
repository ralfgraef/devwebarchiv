FROM nginx:1.27-bookworm

RUN apt-get update \
  && apt-get install -y --no-install-recommends bash ca-certificates curl git gh \
  && rm -rf /var/lib/apt/lists/*

# Remove default nginx static content
RUN rm -rf /usr/share/nginx/html/*

# Copy game files
COPY src/ /usr/share/nginx/html/

# Use an explicit dev nginx server configuration.
COPY .devcontainer/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s \
  CMD curl -fsS http://localhost:8080/ >/dev/null || exit 1

CMD ["nginx", "-g", "daemon off;"]