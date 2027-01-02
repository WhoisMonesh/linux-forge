```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/api.conf
sed -i 's|restart_policy_never|/run/api|g' /etc/tmpfiles.d/api.conf
cat /etc/tmpfiles.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/api.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
