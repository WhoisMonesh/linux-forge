#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-dashboard.service
# Systemd unit: tomcat-dashboard.service (tc259)
[Unit]
LEGACY_DRIFT_TC259
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-dashboard/bin/startup.sh
ExecStop=/opt/tomcat-dashboard/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
