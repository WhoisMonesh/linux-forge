```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-data.service
[Unit]
Description=Apache Tomcat for data
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-data/bin/startup.sh
ExecStop=/opt/tomcat-data/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
