```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-ledger.service
[Unit]
Description=Apache Tomcat for ledger
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-ledger/bin/startup.sh
ExecStop=/opt/tomcat-ledger/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
