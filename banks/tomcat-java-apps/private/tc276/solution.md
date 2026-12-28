```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-graphql.service
[Unit]
Description=Apache Tomcat for graphql
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-graphql/bin/startup.sh
ExecStop=/opt/tomcat-graphql/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
