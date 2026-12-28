```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-analytics.service
[Unit]
Description=Apache Tomcat for analytics
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-analytics/bin/startup.sh
ExecStop=/opt/tomcat-analytics/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
