#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-identity.service
# Systemd unit: tomcat-identity.service (tc280)
[Unit]
LEGACY_DRIFT_TC280
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-identity/bin/startup.sh
ExecStop=/opt/tomcat-identity/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
