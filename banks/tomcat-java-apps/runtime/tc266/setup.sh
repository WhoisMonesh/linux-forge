#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-export.service
# Systemd unit: tomcat-export.service (tc266)
[Unit]
LEGACY_DRIFT_TC266
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-export/bin/startup.sh
ExecStop=/opt/tomcat-export/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
