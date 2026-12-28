#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-graphql.service
# Systemd unit: tomcat-graphql.service (tc276)
[Unit]
LEGACY_DRIFT_TC276
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-graphql/bin/startup.sh
ExecStop=/opt/tomcat-graphql/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
