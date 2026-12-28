```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/iam.rules
alert tcp any any -> any 8949 (msg:"Probe iam"; sid:900050; rev:1;)
EOF
```
