#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-finance.service
# Systemd unit: tomcat-finance.service (tc269)
[Unit]
LEGACY_DRIFT_TC269
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-finance/bin/startup.sh
ExecStop=/opt/tomcat-finance/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
