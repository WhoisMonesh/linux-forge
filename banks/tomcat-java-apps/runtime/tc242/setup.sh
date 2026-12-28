#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-admin.service
# Systemd unit: tomcat-admin.service (tc242)
[Unit]
LEGACY_DRIFT_TC242
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-admin/bin/startup.sh
ExecStop=/opt/tomcat-admin/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
