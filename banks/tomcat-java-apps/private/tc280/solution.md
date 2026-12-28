```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-identity.service
[Unit]
Description=Apache Tomcat for identity
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-identity/bin/startup.sh
ExecStop=/opt/tomcat-identity/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
