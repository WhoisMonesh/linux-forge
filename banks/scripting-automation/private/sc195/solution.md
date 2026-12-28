```bash
grep -n 'LEGACY_DRIFT_SC195' /opt/scripts/audit/cipher.sh
sed -i 's|LEGACY_DRIFT_SC195|stat /etc/shadow|g' /opt/scripts/audit/cipher.sh
chmod +x /opt/scripts/audit/cipher.sh
ls -l /opt/scripts/audit/cipher.sh && head -n 25 /opt/scripts/audit/cipher.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/cipher.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
