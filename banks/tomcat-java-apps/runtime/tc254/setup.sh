#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-chat.service
# Systemd unit: tomcat-chat.service (tc254)
[Unit]
LEGACY_DRIFT_TC254
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-chat/bin/startup.sh
ExecStop=/opt/tomcat-chat/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
