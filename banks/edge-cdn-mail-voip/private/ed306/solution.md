```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/log.rules
alert tcp any any -> any 8957 (msg:"Probe log"; sid:900058; rev:1;)
EOF
```
