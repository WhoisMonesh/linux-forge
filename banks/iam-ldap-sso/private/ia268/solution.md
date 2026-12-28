```bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-chat
auth required pam_faillock.so deny=5 unlock_time=900
# service: chat
EOF
```
