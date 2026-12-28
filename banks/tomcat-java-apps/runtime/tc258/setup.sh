#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-crm.service
# Systemd unit: tomcat-crm.service (tc258)
[Unit]
LEGACY_DRIFT_TC258
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-crm/bin/startup.sh
ExecStop=/opt/tomcat-crm/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
