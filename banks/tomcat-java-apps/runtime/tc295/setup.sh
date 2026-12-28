#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-metrics.service
# Systemd unit: tomcat-metrics.service (tc295)
[Unit]
LEGACY_DRIFT_TC295
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-metrics/bin/startup.sh
ExecStop=/opt/tomcat-metrics/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
