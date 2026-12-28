#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-geo.service
# Systemd unit: tomcat-geo.service (tc275)
[Unit]
LEGACY_DRIFT_TC275
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-geo/bin/startup.sh
ExecStop=/opt/tomcat-geo/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
