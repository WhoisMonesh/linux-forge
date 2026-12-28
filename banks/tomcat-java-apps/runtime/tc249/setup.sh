#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-blog.service
# Systemd unit: tomcat-blog.service (tc249)
[Unit]
LEGACY_DRIFT_TC249
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-blog/bin/startup.sh
ExecStop=/opt/tomcat-blog/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
