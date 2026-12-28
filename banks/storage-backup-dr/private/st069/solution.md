```bash
grep -n 'LEGACY_DRIFT_ST069' /etc/mdadm/conf.d/auth.conf
sed -i 's|LEGACY_DRIFT_ST069|/dev/md/auth|g' /etc/mdadm/conf.d/auth.conf
cat /etc/mdadm/conf.d/auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
