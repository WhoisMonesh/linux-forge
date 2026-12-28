```bash
grep -n 'LEGACY_DRIFT_ST063' /etc/mdadm/conf.d/acct.conf
sed -i 's|LEGACY_DRIFT_ST063|/dev/md/acct|g' /etc/mdadm/conf.d/acct.conf
cat /etc/mdadm/conf.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/acct.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
