#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-partner.service
# Systemd unit: tomcat-partner.service (tc300)
[Unit]
LEGACY_DRIFT_TC300
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-partner/bin/startup.sh
ExecStop=/opt/tomcat-partner/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
