#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-fraud.service
# Systemd unit: tomcat-fraud.service (tc273)
[Unit]
LEGACY_DRIFT_TC273
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-fraud/bin/startup.sh
ExecStop=/opt/tomcat-fraud/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
