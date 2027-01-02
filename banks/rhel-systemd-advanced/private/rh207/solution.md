```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/ci.conf
sed -i 's|restart_policy_never|/run/ci|g' /etc/tmpfiles.d/ci.conf
cat /etc/tmpfiles.d/ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/ci.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
