```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/bill.rules
alert tcp any any -> any 8910 (msg:"Probe bill"; sid:900011; rev:1;)
EOF
```
