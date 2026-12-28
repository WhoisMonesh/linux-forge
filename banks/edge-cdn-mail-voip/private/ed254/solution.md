```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/arch.rules
alert tcp any any -> any 8905 (msg:"Probe arch"; sid:900006; rev:1;)
EOF
```
