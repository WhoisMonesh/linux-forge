```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/bus.rules
alert tcp any any -> any 8913 (msg:"Probe bus"; sid:900014; rev:1;)
EOF
```
