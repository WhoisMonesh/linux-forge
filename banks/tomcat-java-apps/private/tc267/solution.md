```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-feed.service
[Unit]
Description=Apache Tomcat for feed
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-feed/bin/startup.sh
ExecStop=/opt/tomcat-feed/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
