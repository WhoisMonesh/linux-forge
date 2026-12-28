```bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-evt
auth required pam_faillock.so deny=5 unlock_time=900
# service: evt
EOF
```
