#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-accounts.service
# Systemd unit: tomcat-accounts.service (tc241)
[Unit]
LEGACY_DRIFT_TC241
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-accounts/bin/startup.sh
ExecStop=/opt/tomcat-accounts/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
