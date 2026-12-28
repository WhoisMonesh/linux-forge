#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-catalog.service
# Systemd unit: tomcat-catalog.service (tc252)
[Unit]
LEGACY_DRIFT_TC252
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-catalog/bin/startup.sh
ExecStop=/opt/tomcat-catalog/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
