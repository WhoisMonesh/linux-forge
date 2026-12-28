```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cms.rules
alert tcp any any -> any 8922 (msg:"Probe cms"; sid:900023; rev:1;)
EOF
```
