```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cart.rules
alert tcp any any -> any 8916 (msg:"Probe cart"; sid:900017; rev:1;)
EOF
```
