```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-flags.service
[Unit]
Description=Apache Tomcat for flags
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-flags/bin/startup.sh
ExecStop=/opt/tomcat-flags/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
