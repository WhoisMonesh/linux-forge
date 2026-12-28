#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-config.service
# Systemd unit: tomcat-config.service (tc257)
[Unit]
LEGACY_DRIFT_TC257
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-config/bin/startup.sh
ExecStop=/opt/tomcat-config/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
