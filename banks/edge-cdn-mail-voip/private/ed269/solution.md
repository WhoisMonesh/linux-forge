```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/ci.rules
alert tcp any any -> any 8920 (msg:"Probe ci"; sid:900021; rev:1;)
EOF
```
