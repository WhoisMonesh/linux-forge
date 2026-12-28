```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/dns.rules
alert tcp any any -> any 8928 (msg:"Probe dns"; sid:900029; rev:1;)
EOF
```
