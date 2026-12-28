```bash
grep -n 'LEGACY_DRIFT_ST085' /etc/mdadm/conf.d/cms.conf
sed -i 's|LEGACY_DRIFT_ST085|/dev/md/cms|g' /etc/mdadm/conf.d/cms.conf
cat /etc/mdadm/conf.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
