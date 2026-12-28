```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/fin.rules
alert tcp any any -> any 8936 (msg:"Probe fin"; sid:900037; rev:1;)
EOF
```
