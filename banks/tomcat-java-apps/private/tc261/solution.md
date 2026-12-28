```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-docs.service
[Unit]
Description=Apache Tomcat for docs
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-docs/bin/startup.sh
ExecStop=/opt/tomcat-docs/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
