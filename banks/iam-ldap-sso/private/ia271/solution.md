```bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cms
auth required pam_faillock.so deny=5 unlock_time=900
# service: cms
EOF
```
