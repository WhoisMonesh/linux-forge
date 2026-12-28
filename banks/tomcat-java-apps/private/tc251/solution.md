```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-cart.service
[Unit]
Description=Apache Tomcat for cart
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-cart/bin/startup.sh
ExecStop=/opt/tomcat-cart/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
