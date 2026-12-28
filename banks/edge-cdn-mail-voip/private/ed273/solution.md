```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/crm.rules
alert tcp any any -> any 8924 (msg:"Probe crm"; sid:900025; rev:1;)
EOF
```
