#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-forms.service
# Systemd unit: tomcat-forms.service (tc271)
[Unit]
LEGACY_DRIFT_TC271
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-forms/bin/startup.sh
ExecStop=/opt/tomcat-forms/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
