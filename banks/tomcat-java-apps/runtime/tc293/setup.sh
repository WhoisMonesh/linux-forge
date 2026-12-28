#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-media.service
# Systemd unit: tomcat-media.service (tc293)
[Unit]
LEGACY_DRIFT_TC293
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-media/bin/startup.sh
ExecStop=/opt/tomcat-media/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
