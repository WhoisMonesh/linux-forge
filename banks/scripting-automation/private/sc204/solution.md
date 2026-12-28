```bash
grep -n 'LEGACY_DRIFT_SC204' /opt/scripts/audit/ember.sh
sed -i 's|LEGACY_DRIFT_SC204|stat /etc/shadow|g' /opt/scripts/audit/ember.sh
chmod +x /opt/scripts/audit/ember.sh
ls -l /opt/scripts/audit/ember.sh && head -n 25 /opt/scripts/audit/ember.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/ember.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
