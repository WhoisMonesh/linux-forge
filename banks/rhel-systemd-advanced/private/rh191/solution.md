```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/app.conf
sed -i 's|restart_policy_never|/run/app|g' /etc/tmpfiles.d/app.conf
cat /etc/tmpfiles.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/app.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
