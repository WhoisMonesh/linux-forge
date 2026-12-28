#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-mail.service
# Systemd unit: tomcat-mail.service (tc291)
[Unit]
LEGACY_DRIFT_TC291
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-mail/bin/startup.sh
ExecStop=/opt/tomcat-mail/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
