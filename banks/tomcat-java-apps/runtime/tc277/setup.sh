#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-grpc.service
# Systemd unit: tomcat-grpc.service (tc277)
[Unit]
LEGACY_DRIFT_TC277
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-grpc/bin/startup.sh
ExecStop=/opt/tomcat-grpc/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
