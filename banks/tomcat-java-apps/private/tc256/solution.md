```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-cms.service
[Unit]
Description=Apache Tomcat for cms
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-cms/bin/startup.sh
ExecStop=/opt/tomcat-cms/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
