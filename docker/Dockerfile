# Base OS Layer
FROM ubuntu:22.04

# Maintainer & Project Metadata
LABEL maintainer="Abhijit Gope <https://github.com/Dev-Abhi-git>"
LABEL project="azure-docker-apache-webhosting"
LABEL description="Containerized Apache2 web server hosting the Footcap frontend on Microsoft Azure"

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update package index, install Apache2 + Git, and clean apt cache
RUN apt-get update -y && \
    apt-get install -y --no-install-recommends \
        apache2 \
        git \
        ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Deploy Footcap web application source into Apache's default web root
RUN rm -rf /var/www/html/* && \
    git clone https://github.com/codewithsadee/footcap.git /var/www/html

# Expose default HTTP port inside container (mapped to host port 8084 at runtime)
EXPOSE 80

# Run Apache HTTP Server in foreground mode
CMD ["apachectl", "-D", "FOREGROUND"]
