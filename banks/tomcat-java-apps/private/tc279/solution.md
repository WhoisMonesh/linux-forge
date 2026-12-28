```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-hr.service
[Unit]
Description=Apache Tomcat for hr
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-hr/bin/startup.sh
ExecStop=/opt/tomcat-hr/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
