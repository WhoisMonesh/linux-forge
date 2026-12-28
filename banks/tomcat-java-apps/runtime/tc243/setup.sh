#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-analytics.service
# Systemd unit: tomcat-analytics.service (tc243)
[Unit]
LEGACY_DRIFT_TC243
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-analytics/bin/startup.sh
ExecStop=/opt/tomcat-analytics/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
