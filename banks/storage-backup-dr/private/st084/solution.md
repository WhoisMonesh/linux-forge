```bash
grep -n 'LEGACY_DRIFT_ST084' /etc/mdadm/conf.d/cli.conf
sed -i 's|LEGACY_DRIFT_ST084|/dev/md/cli|g' /etc/mdadm/conf.d/cli.conf
cat /etc/mdadm/conf.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cli.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
