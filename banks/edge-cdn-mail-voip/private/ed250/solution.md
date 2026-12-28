```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/adm.rules
alert tcp any any -> any 8901 (msg:"Probe adm"; sid:900002; rev:1;)
EOF
```
