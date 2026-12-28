```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-mobile.service
[Unit]
Description=Apache Tomcat for mobile
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-mobile/bin/startup.sh
ExecStop=/opt/tomcat-mobile/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
