#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-images.service
# Systemd unit: tomcat-images.service (tc281)
[Unit]
LEGACY_DRIFT_TC281
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-images/bin/startup.sh
ExecStop=/opt/tomcat-images/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
