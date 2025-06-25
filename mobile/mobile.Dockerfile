FROM debian:bookworm-slim AS builder

# Install minimal dependencies
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    && rm -rf /var/lib/apt/lists/*

# Install Flutter
RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter
WORKDIR /usr/local/flutter
RUN git checkout stable
ENV PATH="/usr/local/flutter/bin:${PATH}"

# Set up Flutter
RUN flutter doctor -v
RUN flutter config --no-analytics

# Set up app
WORKDIR /app
COPY . .
RUN flutter pub get
RUN flutter build web --release

# Production image
FROM nginx:alpine
COPY --from=builder /app/build/web /usr/share/nginx/html
EXPOSE 80
ENV PORT=80
CMD ["nginx", "-g", "daemon off;"]