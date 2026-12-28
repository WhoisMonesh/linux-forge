#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-downloads.service
# Systemd unit: tomcat-downloads.service (tc262)
[Unit]
LEGACY_DRIFT_TC262
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-downloads/bin/startup.sh
ExecStop=/opt/tomcat-downloads/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
