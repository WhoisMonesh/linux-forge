```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/map.rules
alert tcp any any -> any 8959 (msg:"Probe map"; sid:900060; rev:1;)
EOF
```
