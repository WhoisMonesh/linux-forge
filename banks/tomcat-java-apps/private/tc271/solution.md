```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-forms.service
[Unit]
Description=Apache Tomcat for forms
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-forms/bin/startup.sh
ExecStop=/opt/tomcat-forms/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
