#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-erp.service
# Systemd unit: tomcat-erp.service (tc264)
[Unit]
LEGACY_DRIFT_TC264
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-erp/bin/startup.sh
ExecStop=/opt/tomcat-erp/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
