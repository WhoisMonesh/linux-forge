#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-mobile.service
# Systemd unit: tomcat-mobile.service (tc296)
[Unit]
LEGACY_DRIFT_TC296
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-mobile/bin/startup.sh
ExecStop=/opt/tomcat-mobile/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
