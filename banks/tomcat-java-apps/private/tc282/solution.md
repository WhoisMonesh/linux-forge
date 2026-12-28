```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-ingest.service
[Unit]
Description=Apache Tomcat for ingest
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-ingest/bin/startup.sh
ExecStop=/opt/tomcat-ingest/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
