```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cache.rules
alert tcp any any -> any 8914 (msg:"Probe cache"; sid:900015; rev:1;)
EOF
```
