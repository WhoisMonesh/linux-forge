```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/ing.rules
alert tcp any any -> any 8952 (msg:"Probe ing"; sid:900053; rev:1;)
EOF
```
