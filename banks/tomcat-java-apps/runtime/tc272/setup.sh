#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-forum.service
# Systemd unit: tomcat-forum.service (tc272)
[Unit]
LEGACY_DRIFT_TC272
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-forum/bin/startup.sh
ExecStop=/opt/tomcat-forum/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
