```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/flag.conf
sed -i 's|restart_policy_never|/run/flag|g' /etc/tmpfiles.d/flag.conf
cat /etc/tmpfiles.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/flag.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
