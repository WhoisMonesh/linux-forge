```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-config.service
[Unit]
Description=Apache Tomcat for config
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-config/bin/startup.sh
ExecStop=/opt/tomcat-config/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
