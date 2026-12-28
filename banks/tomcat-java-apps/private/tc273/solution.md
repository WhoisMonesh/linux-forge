```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-fraud.service
[Unit]
Description=Apache Tomcat for fraud
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-fraud/bin/startup.sh
ExecStop=/opt/tomcat-fraud/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
