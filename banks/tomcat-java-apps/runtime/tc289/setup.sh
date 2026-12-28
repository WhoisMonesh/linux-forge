#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-links.service
# Systemd unit: tomcat-links.service (tc289)
[Unit]
LEGACY_DRIFT_TC289
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-links/bin/startup.sh
ExecStop=/opt/tomcat-links/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
