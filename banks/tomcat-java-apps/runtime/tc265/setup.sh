#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-events.service
# Systemd unit: tomcat-events.service (tc265)
[Unit]
LEGACY_DRIFT_TC265
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-events/bin/startup.sh
ExecStop=/opt/tomcat-events/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
