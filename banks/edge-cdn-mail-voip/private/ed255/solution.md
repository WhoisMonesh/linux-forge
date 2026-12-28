```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/auth.rules
alert tcp any any -> any 8906 (msg:"Probe auth"; sid:900007; rev:1;)
EOF
```
