```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/evt.conf
sed -i 's|restart_policy_never|/run/evt|g' /etc/tmpfiles.d/evt.conf
cat /etc/tmpfiles.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/evt.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
