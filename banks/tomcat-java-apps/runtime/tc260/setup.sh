#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-data.service
# Systemd unit: tomcat-data.service (tc260)
[Unit]
LEGACY_DRIFT_TC260
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-data/bin/startup.sh
ExecStop=/opt/tomcat-data/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
