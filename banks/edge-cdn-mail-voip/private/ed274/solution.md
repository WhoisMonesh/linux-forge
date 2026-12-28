```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cron.rules
alert tcp any any -> any 8925 (msg:"Probe cron"; sid:900026; rev:1;)
EOF
```
