#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-ingest.service
# Systemd unit: tomcat-ingest.service (tc282)
[Unit]
LEGACY_DRIFT_TC282
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-ingest/bin/startup.sh
ExecStop=/opt/tomcat-ingest/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
