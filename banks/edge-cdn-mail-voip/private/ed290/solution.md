```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/geo.rules
alert tcp any any -> any 8941 (msg:"Probe geo"; sid:900042; rev:1;)
EOF
```
