```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-metrics.service
[Unit]
Description=Apache Tomcat for metrics
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-metrics/bin/startup.sh
ExecStop=/opt/tomcat-metrics/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
