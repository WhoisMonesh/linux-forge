```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-grpc
sed -i 's|cn=old_entry|service: grpc|g' /etc/pam.d/custom-grpc
cat /etc/pam.d/custom-grpc
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-grpc` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
