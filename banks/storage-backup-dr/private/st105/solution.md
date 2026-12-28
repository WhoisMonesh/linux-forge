```bash
grep -n 'LEGACY_DRIFT_ST105' /etc/mdadm/conf.d/git.conf
sed -i 's|LEGACY_DRIFT_ST105|/dev/md/git|g' /etc/mdadm/conf.d/git.conf
cat /etc/mdadm/conf.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/git.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
