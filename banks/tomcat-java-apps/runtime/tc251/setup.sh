#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-cart.service
# Systemd unit: tomcat-cart.service (tc251)
[Unit]
LEGACY_DRIFT_TC251
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-cart/bin/startup.sh
ExecStop=/opt/tomcat-cart/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
