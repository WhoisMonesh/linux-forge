#!/usr/bin/env bash
mkdir -p /usr/local/bin /etc/systemd/system /opt/backup
cat <<'EOF' > /usr/local/bin/nightly-backup.sh
#!/usr/bin/env bash
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
echo "running backup"
EOF
chmod 644 /usr/local/bin/nightly-backup.sh
cat <<'EOF' > /etc/systemd/system/nightly-backup.timer
[Unit]
Description=Nightly Backup Timer

[Timer]
OnCalendar=yearly
Persistent=true

[Install]
WantedBy=timers.target
EOF
cat <<'EOF' > /opt/backup/config.json
{
  "enabled": false,
  "retentionDays": 3,
  "target": "s3://corp-backups"
}
EOF
