#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-auth.service
# Systemd unit: tomcat-auth.service (tc247)
[Unit]
LEGACY_DRIFT_TC247
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-auth/bin/startup.sh
ExecStop=/opt/tomcat-auth/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
