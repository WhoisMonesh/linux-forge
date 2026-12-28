```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/mail.rules
alert tcp any any -> any 8958 (msg:"Probe mail"; sid:900059; rev:1;)
EOF
```
