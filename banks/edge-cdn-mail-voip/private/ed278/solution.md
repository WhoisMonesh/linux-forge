```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/docs.rules
alert tcp any any -> any 8929 (msg:"Probe docs"; sid:900030; rev:1;)
EOF
```
