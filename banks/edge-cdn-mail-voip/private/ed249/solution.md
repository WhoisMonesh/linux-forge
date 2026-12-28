```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/acct.rules
alert tcp any any -> any 8900 (msg:"Probe acct"; sid:900001; rev:1;)
EOF
```
