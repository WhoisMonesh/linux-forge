```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-downloads.service
[Unit]
Description=Apache Tomcat for downloads
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-downloads/bin/startup.sh
ExecStop=/opt/tomcat-downloads/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
