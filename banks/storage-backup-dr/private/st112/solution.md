```bash
grep -n 'LEGACY_DRIFT_ST112' /etc/mdadm/conf.d/iam.conf
sed -i 's|LEGACY_DRIFT_ST112|/dev/md/iam|g' /etc/mdadm/conf.d/iam.conf
cat /etc/mdadm/conf.d/iam.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/iam.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
