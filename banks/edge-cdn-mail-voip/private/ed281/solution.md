```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/evt.rules
alert tcp any any -> any 8932 (msg:"Probe evt"; sid:900033; rev:1;)
EOF
```
