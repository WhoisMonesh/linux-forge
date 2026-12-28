```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-booking.service
[Unit]
Description=Apache Tomcat for booking
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-booking/bin/startup.sh
ExecStop=/opt/tomcat-booking/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
