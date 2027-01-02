```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/hr.conf
sed -i 's|restart_policy_never|/run/hr|g' /etc/tmpfiles.d/hr.conf
cat /etc/tmpfiles.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/hr.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
