#!/bin/bash

# Simple Bash script to record RTSP stream from Tiandy or other IP-cameras
# with minimum system requirements and CPU consumption.

if [ $# -lt 3 ]; then
    echo "Usage: $0 <host> <username> <password>"
    echo "Example: $0 ulaz admin mypass"
    exit 1
fi

HOST="$1"
USER="$2"
PASS="$3"

RTSP_URL="rtsp://$USER:$PASS@$HOST"

# adjust this to your file storage path
OUTPUT_DIR="/mnt/cameras/record/$HOST"
mkdir -p "$OUTPUT_DIR"
echo "$(date) - Starting recording for $HOST → $OUTPUT_DIR"

while true; do
  ffmpeg -rtsp_transport tcp -i "$RTSP_URL" \
    -c copy -f segment -segment_time 600 -reset_timestamps 1 -strftime 1 \
    "$OUTPUT_DIR/%Y-%m-%d %H:%M.mkv"
  echo "$(date) - Stream interrupted for $HOST, retrying in 5 seconds..."
  sleep 5  # Short delay before retrying if stream drops
done
