```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/cache.conf
sed -i 's|restart_policy_never|/run/cache|g' /etc/tmpfiles.d/cache.conf
cat /etc/tmpfiles.d/cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cache.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
