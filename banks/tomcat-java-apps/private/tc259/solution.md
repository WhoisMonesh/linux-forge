```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-dashboard.service
[Unit]
Description=Apache Tomcat for dashboard
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-dashboard/bin/startup.sh
ExecStop=/opt/tomcat-dashboard/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
