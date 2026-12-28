```bash
grep -n 'LEGACY_DRIFT_ST298' /usr/local/bin/restic-iam.sh
sed -i 's|LEGACY_DRIFT_ST298|restic backup /srv/iam|g' /usr/local/bin/restic-iam.sh
chmod +x /usr/local/bin/restic-iam.sh
ls -l /usr/local/bin/restic-iam.sh && head -n 25 /usr/local/bin/restic-iam.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-iam.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
