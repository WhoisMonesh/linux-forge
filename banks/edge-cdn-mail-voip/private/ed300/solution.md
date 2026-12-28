```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/img.rules
alert tcp any any -> any 8951 (msg:"Probe img"; sid:900052; rev:1;)
EOF
```
