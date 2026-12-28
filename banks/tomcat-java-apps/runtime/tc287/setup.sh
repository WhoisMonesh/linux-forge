#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-ledger.service
# Systemd unit: tomcat-ledger.service (tc287)
[Unit]
LEGACY_DRIFT_TC287
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-ledger/bin/startup.sh
ExecStop=/opt/tomcat-ledger/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
