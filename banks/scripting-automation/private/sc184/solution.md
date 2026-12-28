```bash
grep -n 'LEGACY_DRIFT_SC184' /opt/scripts/audit/delta.sh
sed -i 's|LEGACY_DRIFT_SC184|stat /etc/shadow|g' /opt/scripts/audit/delta.sh
chmod +x /opt/scripts/audit/delta.sh
ls -l /opt/scripts/audit/delta.sh && head -n 25 /opt/scripts/audit/delta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/delta.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
