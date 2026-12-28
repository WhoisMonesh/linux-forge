```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cli.rules
alert tcp any any -> any 8921 (msg:"Probe cli"; sid:900022; rev:1;)
EOF
```
