This is a lightweight script to record RTSP streams from IP cameras using ffmpeg with minimal CPU and system resource usage.
I replaced ZoneMinder (which used 25–30% CPU even in stream-copy mode) with this solution.
No face detection, no motion alerts, no web UI — just reliable recording to disk.
Perfect for running on a low-power machine or even a Raspberry Pi / old PC.

Installation for Ubuntu 22.04/24.04:
1) Install ffmpeg;
2) Create mount point in /etc/fstab for video files storage, add this to record-cam.sh;
3) Copy record-cam.sh to /usr/local/bin;
4) Add hosts/login/pass for IP-cameras + mount point in record-cam.service;
5) Copy record-cam.service to /etc/systemd/system;
6) sudo systemctl daemon-reload;
7) Start the service - systemctl enable --now record-cam;
8) Check if it working: systemctl status record-cam,
to check logs: journalctl -u record-cam.
9) Add crontab entry to remove old files (>7 days):
sudo crontab -e
0 2 * * * find /mnt/cameras/record/ -type f -name "*.mkv" -mtime +7 -delete
