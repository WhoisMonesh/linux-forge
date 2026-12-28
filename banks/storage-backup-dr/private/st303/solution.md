```bash
grep -n 'LEGACY_DRIFT_ST303' /usr/local/bin/restic-job.sh
sed -i 's|LEGACY_DRIFT_ST303|restic backup /srv/job|g' /usr/local/bin/restic-job.sh
chmod +x /usr/local/bin/restic-job.sh
ls -l /usr/local/bin/restic-job.sh && head -n 25 /usr/local/bin/restic-job.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-job.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
