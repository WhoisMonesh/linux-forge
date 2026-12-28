#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-checkout.service
# Systemd unit: tomcat-checkout.service (tc255)
[Unit]
LEGACY_DRIFT_TC255
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-checkout/bin/startup.sh
ExecStop=/opt/tomcat-checkout/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
