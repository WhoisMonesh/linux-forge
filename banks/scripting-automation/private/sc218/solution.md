```bash
grep -n 'LEGACY_DRIFT_SC218' /opt/scripts/audit/jet.sh
sed -i 's|LEGACY_DRIFT_SC218|stat /etc/shadow|g' /opt/scripts/audit/jet.sh
chmod +x /opt/scripts/audit/jet.sh
ls -l /opt/scripts/audit/jet.sh && head -n 25 /opt/scripts/audit/jet.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/jet.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
