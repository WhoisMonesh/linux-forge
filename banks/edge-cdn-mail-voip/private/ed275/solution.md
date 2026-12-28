```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/data.rules
alert tcp any any -> any 8926 (msg:"Probe data"; sid:900027; rev:1;)
EOF
```
