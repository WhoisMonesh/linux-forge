```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-cdn.service
[Unit]
Description=Apache Tomcat for cdn
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-cdn/bin/startup.sh
ExecStop=/opt/tomcat-cdn/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
