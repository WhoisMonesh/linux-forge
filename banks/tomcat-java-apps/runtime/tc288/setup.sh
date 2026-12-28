#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-legal.service
# Systemd unit: tomcat-legal.service (tc288)
[Unit]
LEGACY_DRIFT_TC288
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-legal/bin/startup.sh
ExecStop=/opt/tomcat-legal/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
