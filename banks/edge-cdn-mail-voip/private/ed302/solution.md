```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/inv.rules
alert tcp any any -> any 8953 (msg:"Probe inv"; sid:900054; rev:1;)
EOF
```
