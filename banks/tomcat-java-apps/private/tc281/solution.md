```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-images.service
[Unit]
Description=Apache Tomcat for images
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-images/bin/startup.sh
ExecStop=/opt/tomcat-images/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
