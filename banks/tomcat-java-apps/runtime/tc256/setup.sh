#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-cms.service
# Systemd unit: tomcat-cms.service (tc256)
[Unit]
old_tomcat_opt
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-cms/bin/startup.sh
ExecStop=/opt/tomcat-cms/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
