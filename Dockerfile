FROM python:3.11-slim

# Set environment so fonts and locales work correctly
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# Install system dependencies for WeasyPrint
RUN apt-get update && apt-get install -y \
    build-essential \
    libcairo2 \
    libcairo2-dev \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    libgdk-pixbuf-2.0-0 \
    libffi-dev \
    shared-mime-info \
    librsvg2-2 \
    fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

COPY . .

# Install Python dependencies
RUN pip install -r requirements.txt

EXPOSE 8081


# Copy your app
WORKDIR /app
COPY . /app

# Expose NiceGUI’s default port
EXPOSE 8080

# Run your NiceGUI app
CMD ["python", "main.py"]
