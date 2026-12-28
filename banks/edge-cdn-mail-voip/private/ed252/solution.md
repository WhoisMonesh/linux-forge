```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/api.rules
alert tcp any any -> any 8903 (msg:"Probe api"; sid:900004; rev:1;)
EOF
```
