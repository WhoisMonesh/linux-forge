```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/idx.conf
sed -i 's|restart_policy_never|/run/idx|g' /etc/tmpfiles.d/idx.conf
cat /etc/tmpfiles.d/idx.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/idx.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
