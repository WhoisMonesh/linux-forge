#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-gateway.service
# Systemd unit: tomcat-gateway.service (tc274)
[Unit]
LEGACY_DRIFT_TC274
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-gateway/bin/startup.sh
ExecStop=/opt/tomcat-gateway/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
