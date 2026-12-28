#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-docs.service
# Systemd unit: tomcat-docs.service (tc261)
[Unit]
LEGACY_DRIFT_TC261
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-docs/bin/startup.sh
ExecStop=/opt/tomcat-docs/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
