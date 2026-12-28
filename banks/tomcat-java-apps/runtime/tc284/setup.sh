#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-invoice.service
# Systemd unit: tomcat-invoice.service (tc284)
[Unit]
LEGACY_DRIFT_TC284
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-invoice/bin/startup.sh
ExecStop=/opt/tomcat-invoice/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
