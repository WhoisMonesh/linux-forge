```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-members.service
[Unit]
Description=Apache Tomcat for members
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-members/bin/startup.sh
ExecStop=/opt/tomcat-members/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
