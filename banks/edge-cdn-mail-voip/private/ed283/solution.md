```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/fed.rules
alert tcp any any -> any 8934 (msg:"Probe fed"; sid:900035; rev:1;)
EOF
```
