```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-forum.service
[Unit]
Description=Apache Tomcat for forum
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-forum/bin/startup.sh
ExecStop=/opt/tomcat-forum/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
