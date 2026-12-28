```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-blog.service
[Unit]
Description=Apache Tomcat for blog
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-blog/bin/startup.sh
ExecStop=/opt/tomcat-blog/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
