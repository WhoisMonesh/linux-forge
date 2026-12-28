#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-inventory.service
# Systemd unit: tomcat-inventory.service (tc283)
[Unit]
LEGACY_DRIFT_TC283
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-inventory/bin/startup.sh
ExecStop=/opt/tomcat-inventory/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
