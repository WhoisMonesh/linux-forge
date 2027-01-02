```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/map.conf
sed -i 's|restart_policy_never|/run/map|g' /etc/tmpfiles.d/map.conf
cat /etc/tmpfiles.d/map.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/map.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
