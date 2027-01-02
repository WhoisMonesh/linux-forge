```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/cert.conf
sed -i 's|restart_policy_never|/run/cert|g' /etc/tmpfiles.d/cert.conf
cat /etc/tmpfiles.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cert.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
