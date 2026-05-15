# Base image: customize as needed for your use case
FROM debian:bookworm-slim

# Avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install minimal system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    && rm -rf /var/lib/apt/lists/*

# Add your package installations or configuration here.
# If this image will be used in Codespaces, keep git installed.
RUN echo "Image setup complete"