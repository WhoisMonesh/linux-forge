```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/idx.rules
alert tcp any any -> any 8950 (msg:"Probe idx"; sid:900051; rev:1;)
EOF
```
