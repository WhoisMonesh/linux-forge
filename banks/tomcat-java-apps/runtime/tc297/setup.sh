#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-notify.service
# Systemd unit: tomcat-notify.service (tc297)
[Unit]
LEGACY_DRIFT_TC297
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-notify/bin/startup.sh
ExecStop=/opt/tomcat-notify/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
