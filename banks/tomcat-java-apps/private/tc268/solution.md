```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-files.service
[Unit]
Description=Apache Tomcat for files
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-files/bin/startup.sh
ExecStop=/opt/tomcat-files/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
