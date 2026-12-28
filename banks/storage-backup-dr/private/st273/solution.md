```bash
grep -n 'LEGACY_DRIFT_ST273' /usr/local/bin/restic-crm.sh
sed -i 's|LEGACY_DRIFT_ST273|restic backup /srv/crm|g' /usr/local/bin/restic-crm.sh
chmod +x /usr/local/bin/restic-crm.sh
ls -l /usr/local/bin/restic-crm.sh && head -n 25 /usr/local/bin/restic-crm.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-crm.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
