```bash
grep -n 'LEGACY_DRIFT_D016' /usr/local/bin/pkg-audit.sh
sed -i 's|LEGACY_DRIFT_D016|apt list|g' /usr/local/bin/pkg-audit.sh
chmod +x /usr/local/bin/pkg-audit.sh
ls -l /usr/local/bin/pkg-audit.sh && head -n 25 /usr/local/bin/pkg-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/pkg-audit.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
