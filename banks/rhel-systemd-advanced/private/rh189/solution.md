```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/alert.conf
sed -i 's|restart_policy_never|/run/alert|g' /etc/tmpfiles.d/alert.conf
cat /etc/tmpfiles.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/alert.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
