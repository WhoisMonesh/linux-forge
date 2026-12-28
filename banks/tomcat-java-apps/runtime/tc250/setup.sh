#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-booking.service
# Systemd unit: tomcat-booking.service (tc250)
[Unit]
LEGACY_DRIFT_TC250
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-booking/bin/startup.sh
ExecStop=/opt/tomcat-booking/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
