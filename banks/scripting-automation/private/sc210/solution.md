```bash
grep -n 'LEGACY_DRIFT_SC210' /opt/scripts/audit/fusion.sh
sed -i 's|LEGACY_DRIFT_SC210|stat /etc/shadow|g' /opt/scripts/audit/fusion.sh
chmod +x /opt/scripts/audit/fusion.sh
ls -l /opt/scripts/audit/fusion.sh && head -n 25 /opt/scripts/audit/fusion.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/fusion.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
