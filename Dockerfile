FROM python:3.11-slim

# Install system dependencies for buildozer/python-for-android
RUN apt-get update && apt-get install -y \
    git zip unzip default-jdk \
    build-essential libffi-dev libssl-dev \
    libsqlite3-dev zlib1g-dev libjpeg-dev libfreetype6-dev \
    libbz2-dev libreadline-dev libncurses5-dev libncursesw5-dev \
    autoconf automake libtool pkg-config autotools-dev m4 \
    && rm -rf /var/lib/apt/lists/*

# Upgrade pip and install build tools
RUN pip install --upgrade pip setuptools wheel cython

# Install buildozer + python-for-android
RUN pip install buildozer python-for-android

# Set working directory inside container
WORKDIR /app

# Copy project files into container
COPY . /app
