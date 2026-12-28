```bash
grep -n 'LEGACY_DRIFT_SC215' /opt/scripts/audit/horizon.sh
sed -i 's|LEGACY_DRIFT_SC215|stat /etc/shadow|g' /opt/scripts/audit/horizon.sh
chmod +x /opt/scripts/audit/horizon.sh
ls -l /opt/scripts/audit/horizon.sh && head -n 25 /opt/scripts/audit/horizon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/horizon.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
