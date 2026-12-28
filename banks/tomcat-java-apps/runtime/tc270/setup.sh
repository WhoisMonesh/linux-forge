#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-flags.service
# Systemd unit: tomcat-flags.service (tc270)
[Unit]
LEGACY_DRIFT_TC270
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-flags/bin/startup.sh
ExecStop=/opt/tomcat-flags/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
