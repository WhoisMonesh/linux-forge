```bash
grep -n 'LEGACY_DRIFT_SC208' /opt/scripts/audit/forge.sh
sed -i 's|LEGACY_DRIFT_SC208|stat /etc/shadow|g' /opt/scripts/audit/forge.sh
chmod +x /opt/scripts/audit/forge.sh
ls -l /opt/scripts/audit/forge.sh && head -n 25 /opt/scripts/audit/forge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/forge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
