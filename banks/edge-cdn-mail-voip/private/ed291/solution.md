```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/git.rules
alert tcp any any -> any 8942 (msg:"Probe git"; sid:900043; rev:1;)
EOF
```
