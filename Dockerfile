# 🚀 Jellyfin Cloud Server (Free Hosting Ready)
FROM jellyfin/jellyfin:latest

# Expose the default Jellyfin port
EXPOSE 8096

# Set environment variables
ENV JELLYFIN_PublishedServerUrl=http://0.0.0.0:8096
ENV TZ=Asia/Kolkata

# Create media folders
RUN mkdir -p /media/movies /media/shows /config /cache

# Set working directory
WORKDIR /jellyfin

# Start Jellyfin
CMD ["jellyfin", "--datadir", "/config", "--cachedir", "/cache", "--ffmpeg", "/usr/bin/ffmpeg"]
