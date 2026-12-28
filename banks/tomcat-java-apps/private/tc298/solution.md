```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-oauth.service
[Unit]
Description=Apache Tomcat for oauth
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-oauth/bin/startup.sh
ExecStop=/opt/tomcat-oauth/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
