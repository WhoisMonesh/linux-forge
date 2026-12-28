```bash
grep -n 'LEGACY_DRIFT_SC223' /opt/scripts/audit/legacy.sh
sed -i 's|LEGACY_DRIFT_SC223|stat /etc/shadow|g' /opt/scripts/audit/legacy.sh
chmod +x /opt/scripts/audit/legacy.sh
ls -l /opt/scripts/audit/legacy.sh && head -n 25 /opt/scripts/audit/legacy.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/legacy.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
