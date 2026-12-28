```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/flag.rules
alert tcp any any -> any 8937 (msg:"Probe flag"; sid:900038; rev:1;)
EOF
```
