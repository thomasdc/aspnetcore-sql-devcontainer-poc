# .devcontainer/Dockerfile
FROM mcr.microsoft.com/dotnet/sdk:8.0

# Optional handy tools
RUN apt-get update && apt-get install -y \
    git curl unzip procps iputils-ping \
    && rm -rf /var/lib/apt/lists/*
