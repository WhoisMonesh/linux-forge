```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/gw.conf
sed -i 's|restart_policy_never|/run/gw|g' /etc/tmpfiles.d/gw.conf
cat /etc/tmpfiles.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/gw.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
