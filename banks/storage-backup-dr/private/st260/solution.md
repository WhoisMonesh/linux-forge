```bash
grep -n 'LEGACY_DRIFT_ST260' /usr/local/bin/restic-blob.sh
sed -i 's|LEGACY_DRIFT_ST260|restic backup /srv/blob|g' /usr/local/bin/restic-blob.sh
chmod +x /usr/local/bin/restic-blob.sh
ls -l /usr/local/bin/restic-blob.sh && head -n 25 /usr/local/bin/restic-blob.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-blob.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
