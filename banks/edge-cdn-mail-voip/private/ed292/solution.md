```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/gql.rules
alert tcp any any -> any 8943 (msg:"Probe gql"; sid:900044; rev:1;)
EOF
```
