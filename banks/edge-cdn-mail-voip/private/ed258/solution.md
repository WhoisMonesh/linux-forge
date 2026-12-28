```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/batch.rules
alert tcp any any -> any 8909 (msg:"Probe batch"; sid:900010; rev:1;)
EOF
```
