```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/bill.conf
sed -i 's|restart_policy_never|/run/bill|g' /etc/tmpfiles.d/bill.conf
cat /etc/tmpfiles.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/bill.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
