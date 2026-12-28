#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-feed.service
# Systemd unit: tomcat-feed.service (tc267)
[Unit]
LEGACY_DRIFT_TC267
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-feed/bin/startup.sh
ExecStop=/opt/tomcat-feed/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
