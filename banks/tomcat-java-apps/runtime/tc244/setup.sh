#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-api.service
# Systemd unit: tomcat-api.service (tc244)
[Unit]
LEGACY_DRIFT_TC244
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-api/bin/startup.sh
ExecStop=/opt/tomcat-api/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
