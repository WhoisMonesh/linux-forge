```bash
grep -n 'LEGACY_DRIFT_ST068' /etc/mdadm/conf.d/arch.conf
sed -i 's|LEGACY_DRIFT_ST068|/dev/md/arch|g' /etc/mdadm/conf.d/arch.conf
cat /etc/mdadm/conf.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/arch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
