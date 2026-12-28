```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-checkout.service
[Unit]
Description=Apache Tomcat for checkout
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-checkout/bin/startup.sh
ExecStop=/opt/tomcat-checkout/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
