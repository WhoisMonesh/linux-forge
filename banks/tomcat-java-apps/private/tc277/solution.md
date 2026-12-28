```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-grpc.service
[Unit]
Description=Apache Tomcat for grpc
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-grpc/bin/startup.sh
ExecStop=/opt/tomcat-grpc/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
