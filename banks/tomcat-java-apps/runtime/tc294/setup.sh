#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-members.service
# Systemd unit: tomcat-members.service (tc294)
[Unit]
LEGACY_DRIFT_TC294
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-members/bin/startup.sh
ExecStop=/opt/tomcat-members/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
