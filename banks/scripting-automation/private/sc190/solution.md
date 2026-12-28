```bash
grep -n 'LEGACY_DRIFT_SC190' /opt/scripts/audit/atlas.sh
sed -i 's|LEGACY_DRIFT_SC190|stat /etc/shadow|g' /opt/scripts/audit/atlas.sh
chmod +x /opt/scripts/audit/atlas.sh
ls -l /opt/scripts/audit/atlas.sh && head -n 25 /opt/scripts/audit/atlas.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/atlas.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
