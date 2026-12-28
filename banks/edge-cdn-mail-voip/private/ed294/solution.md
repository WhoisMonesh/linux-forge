```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/gw.rules
alert tcp any any -> any 8945 (msg:"Probe gw"; sid:900046; rev:1;)
EOF
```
