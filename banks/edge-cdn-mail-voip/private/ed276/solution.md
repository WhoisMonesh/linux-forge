```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/db.rules
alert tcp any any -> any 8927 (msg:"Probe db"; sid:900028; rev:1;)
EOF
```
