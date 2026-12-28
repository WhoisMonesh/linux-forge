```bash
grep -n 'LEGACY_DRIFT_SC235' /opt/scripts/audit/oasis.sh
sed -i 's|LEGACY_DRIFT_SC235|stat /etc/shadow|g' /opt/scripts/audit/oasis.sh
chmod +x /opt/scripts/audit/oasis.sh
ls -l /opt/scripts/audit/oasis.sh && head -n 25 /opt/scripts/audit/oasis.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/oasis.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
