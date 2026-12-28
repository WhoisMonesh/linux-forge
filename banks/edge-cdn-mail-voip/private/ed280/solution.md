```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/etl.rules
alert tcp any any -> any 8931 (msg:"Probe etl"; sid:900032; rev:1;)
EOF
```
