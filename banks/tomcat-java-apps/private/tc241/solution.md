```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-accounts.service
[Unit]
Description=Apache Tomcat for accounts
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-accounts/bin/startup.sh
ExecStop=/opt/tomcat-accounts/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
