```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/ha.rules
alert tcp any any -> any 8946 (msg:"Probe ha"; sid:900047; rev:1;)
EOF
```
