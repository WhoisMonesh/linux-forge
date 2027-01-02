```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/acct.conf
sed -i 's|restart_policy_never|/run/acct|g' /etc/tmpfiles.d/acct.conf
cat /etc/tmpfiles.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/acct.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
