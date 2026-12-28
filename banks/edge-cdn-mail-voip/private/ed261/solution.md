```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/boot.rules
alert tcp any any -> any 8912 (msg:"Probe boot"; sid:900013; rev:1;)
EOF
```
