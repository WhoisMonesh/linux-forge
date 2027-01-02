```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/fed.conf
sed -i 's|restart_policy_never|/run/fed|g' /etc/tmpfiles.d/fed.conf
cat /etc/tmpfiles.d/fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/fed.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
