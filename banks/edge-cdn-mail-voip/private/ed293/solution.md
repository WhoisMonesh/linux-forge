```bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/grpc.rules
alert tcp any any -> any 8944 (msg:"Probe grpc"; sid:900045; rev:1;)
EOF
```
