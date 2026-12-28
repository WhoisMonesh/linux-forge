```bash
grep -n 'LEGACY_DRIFT_ST093' /etc/mdadm/conf.d/edge.conf
sed -i 's|LEGACY_DRIFT_ST093|/dev/md/edge|g' /etc/mdadm/conf.d/edge.conf
cat /etc/mdadm/conf.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
