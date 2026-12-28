```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-geo.service
[Unit]
Description=Apache Tomcat for geo
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-geo/bin/startup.sh
ExecStop=/opt/tomcat-geo/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
