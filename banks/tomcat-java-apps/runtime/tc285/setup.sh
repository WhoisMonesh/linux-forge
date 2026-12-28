#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-jobs.service
# Systemd unit: tomcat-jobs.service (tc285)
[Unit]
LEGACY_DRIFT_TC285
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-jobs/bin/startup.sh
ExecStop=/opt/tomcat-jobs/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
