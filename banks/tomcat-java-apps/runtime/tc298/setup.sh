#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-oauth.service
# Systemd unit: tomcat-oauth.service (tc298)
[Unit]
LEGACY_DRIFT_TC298
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-oauth/bin/startup.sh
ExecStop=/opt/tomcat-oauth/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
