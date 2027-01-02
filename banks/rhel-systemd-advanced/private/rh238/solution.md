```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/img.conf
sed -i 's|restart_policy_never|/run/img|g' /etc/tmpfiles.d/img.conf
cat /etc/tmpfiles.d/img.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/img.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
