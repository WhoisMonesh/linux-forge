```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-auth.service
[Unit]
Description=Apache Tomcat for auth
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-auth/bin/startup.sh
ExecStop=/opt/tomcat-auth/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
