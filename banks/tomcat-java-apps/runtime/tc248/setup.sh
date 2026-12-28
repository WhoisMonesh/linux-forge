#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-billing.service
# Systemd unit: tomcat-billing.service (tc248)
[Unit]
LEGACY_DRIFT_TC248
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-billing/bin/startup.sh
ExecStop=/opt/tomcat-billing/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
