#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-email.service
# Systemd unit: tomcat-email.service (tc263)
[Unit]
LEGACY_DRIFT_TC263
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-email/bin/startup.sh
ExecStop=/opt/tomcat-email/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
