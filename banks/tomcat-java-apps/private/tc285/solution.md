```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-jobs.service
[Unit]
Description=Apache Tomcat for jobs
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-jobs/bin/startup.sh
ExecStop=/opt/tomcat-jobs/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
