```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/bak.rules
alert tcp any any -> any 8908 (msg:"Probe bak"; sid:900009; rev:1;)
EOF
```
