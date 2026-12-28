```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/edge.rules
alert tcp any any -> any 8930 (msg:"Probe edge"; sid:900031; rev:1;)
EOF
```
