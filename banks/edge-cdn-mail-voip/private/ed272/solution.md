```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/core.rules
alert tcp any any -> any 8923 (msg:"Probe core"; sid:900024; rev:1;)
EOF
```
