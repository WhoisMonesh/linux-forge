#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-maps.service
# Systemd unit: tomcat-maps.service (tc292)
[Unit]
LEGACY_DRIFT_TC292
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-maps/bin/startup.sh
ExecStop=/opt/tomcat-maps/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
