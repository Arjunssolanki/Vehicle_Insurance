# 1. Use the modern Debian Bookworm image to match your successful CI/CD pipeline
FROM python:3.10-slim-bookworm

# Set the working directory
WORKDIR /app

# 2. Install minimal system binaries required to build modern C-extensions
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# 3. Upgrade core pip utilities to manage modern package wheels
RUN pip install --no-cache-dir --upgrade pip setuptools wheel

# Copy requirements first to leverage Docker layer caching
COPY requirements.txt /app/

# Install the dependencies without cache overhead
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of your application code
COPY . /app

# Expose the port your flask/web application listens on
EXPOSE 5000

# Command to run your specific application file
CMD ["python3", "app2.py"]
