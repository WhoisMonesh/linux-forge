```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/hr.rules
alert tcp any any -> any 8948 (msg:"Probe hr"; sid:900049; rev:1;)
EOF
```
