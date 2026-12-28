```bash
grep -n 'LEGACY_DRIFT_SC182' /opt/scripts/audit/beta.sh
sed -i 's|LEGACY_DRIFT_SC182|stat /etc/shadow|g' /opt/scripts/audit/beta.sh
chmod +x /opt/scripts/audit/beta.sh
ls -l /opt/scripts/audit/beta.sh && head -n 25 /opt/scripts/audit/beta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/beta.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
