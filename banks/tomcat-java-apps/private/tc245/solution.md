```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-assets.service
[Unit]
Description=Apache Tomcat for assets
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-assets/bin/startup.sh
ExecStop=/opt/tomcat-assets/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
