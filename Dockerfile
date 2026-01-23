# Use Python 3.11 slim image as base
FROM python:3.11-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    DEBIAN_FRONTEND=noninteractive \
    NODE_VERSION=18

# Set work directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    # Essential build tools
    build-essential \
    pkg-config \
    curl \
    ca-certificates \
    gnupg \
    # FFmpeg for audio processing
    ffmpeg \
    # Tesseract OCR for document processing
    tesseract-ocr \
    tesseract-ocr-eng \
    tesseract-ocr-urd \
    # Image processing libraries
    libjpeg-dev \
    libpng-dev \
    libtiff-dev \
    # PostgreSQL client
    libpq-dev \
    # Additional libraries
    libffi-dev \
    libssl-dev \
    # Git for some Python packages
    git \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js from NodeSource
RUN curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash - \
    && apt-get update \
    && apt-get install -y --no-install-recommends nodejs \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install npm (NodeSource should include it, but ensure it's available)
RUN curl -L https://www.npmjs.com/install.sh | sh || \
    (curl -L https://raw.githubusercontent.com/npm/cli/latest/scripts/install.sh | sh) || \
    (corepack enable && corepack prepare npm@latest --activate)

# Copy package files first for better Docker layer caching
COPY package*.json /app/

# Install Node.js dependencies
RUN npm ci --only=production=false

# Copy requirements file
COPY requirements.txt /app/

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . /app/

# Create directories for media and static files
RUN mkdir -p /app/media /app/staticfiles_collected && \
    chmod +x /app/manage.py

# Build Tailwind CSS for production
RUN npm run build:css:prod

# Collect static files (will be overridden in docker-compose for development)
RUN python manage.py collectstatic --noinput --clear || true

# Expose port
EXPOSE 8000

# Default command (can be overridden in docker-compose)
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
