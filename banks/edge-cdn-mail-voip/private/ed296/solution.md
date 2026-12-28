```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/hook.rules
alert tcp any any -> any 8947 (msg:"Probe hook"; sid:900048; rev:1;)
EOF
```
