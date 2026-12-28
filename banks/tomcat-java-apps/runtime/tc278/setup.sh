#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-helpdesk.service
# Systemd unit: tomcat-helpdesk.service (tc278)
[Unit]
LEGACY_DRIFT_TC278
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-helpdesk/bin/startup.sh
ExecStop=/opt/tomcat-helpdesk/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
