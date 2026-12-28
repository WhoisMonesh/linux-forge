```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/app.rules
alert tcp any any -> any 8904 (msg:"Probe app"; sid:900005; rev:1;)
EOF
```
