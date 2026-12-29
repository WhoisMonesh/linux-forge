#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-cdn.service
# Systemd unit: tomcat-cdn.service (tc253)
[Unit]
old_tomcat_opt
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-cdn/bin/startup.sh
ExecStop=/opt/tomcat-cdn/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
