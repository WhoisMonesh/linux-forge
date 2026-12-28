#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-files.service
# Systemd unit: tomcat-files.service (tc268)
[Unit]
LEGACY_DRIFT_TC268
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-files/bin/startup.sh
ExecStop=/opt/tomcat-files/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
