#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-orders.service
# Systemd unit: tomcat-orders.service (tc299)
[Unit]
LEGACY_DRIFT_TC299
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-orders/bin/startup.sh
ExecStop=/opt/tomcat-orders/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
