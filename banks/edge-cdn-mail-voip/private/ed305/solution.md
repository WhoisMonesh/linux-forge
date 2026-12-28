```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/kiosk.rules
alert tcp any any -> any 8956 (msg:"Probe kiosk"; sid:900057; rev:1;)
EOF
```
