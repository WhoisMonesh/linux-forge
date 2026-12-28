```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-orders.service
[Unit]
Description=Apache Tomcat for orders
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-orders/bin/startup.sh
ExecStop=/opt/tomcat-orders/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
