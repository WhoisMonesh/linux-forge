#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-loyalty.service
# Systemd unit: tomcat-loyalty.service (tc290)
[Unit]
LEGACY_DRIFT_TC290
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-loyalty/bin/startup.sh
ExecStop=/opt/tomcat-loyalty/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
