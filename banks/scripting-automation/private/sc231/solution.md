```bash
grep -n 'LEGACY_DRIFT_SC231' /opt/scripts/audit/nexus.sh
sed -i 's|LEGACY_DRIFT_SC231|stat /etc/shadow|g' /opt/scripts/audit/nexus.sh
chmod +x /opt/scripts/audit/nexus.sh
ls -l /opt/scripts/audit/nexus.sh && head -n 25 /opt/scripts/audit/nexus.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/nexus.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
