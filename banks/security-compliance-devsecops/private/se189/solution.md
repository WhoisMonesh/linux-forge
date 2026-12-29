```bash
grep -n 'insecure_default_cfg' /etc/apparmor.d/local/alert
sed -i 's|insecure_default_cfg|/usr/local/bin/alert|g' /etc/apparmor.d/local/alert
cat /etc/apparmor.d/local/alert
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/alert` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
