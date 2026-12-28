```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-media.service
[Unit]
Description=Apache Tomcat for media
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-media/bin/startup.sh
ExecStop=/opt/tomcat-media/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
