```bash
grep -n 'LEGACY_DRIFT_SC240' /opt/scripts/audit/peak.sh
sed -i 's|LEGACY_DRIFT_SC240|stat /etc/shadow|g' /opt/scripts/audit/peak.sh
chmod +x /opt/scripts/audit/peak.sh
ls -l /opt/scripts/audit/peak.sh && head -n 25 /opt/scripts/audit/peak.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/peak.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
