```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/form.rules
alert tcp any any -> any 8939 (msg:"Probe form"; sid:900040; rev:1;)
EOF
```
