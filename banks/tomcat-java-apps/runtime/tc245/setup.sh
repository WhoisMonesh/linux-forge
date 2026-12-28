#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-assets.service
# Systemd unit: tomcat-assets.service (tc245)
[Unit]
LEGACY_DRIFT_TC245
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-assets/bin/startup.sh
ExecStop=/opt/tomcat-assets/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
