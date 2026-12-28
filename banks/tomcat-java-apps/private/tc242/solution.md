```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-admin.service
[Unit]
Description=Apache Tomcat for admin
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-admin/bin/startup.sh
ExecStop=/opt/tomcat-admin/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
