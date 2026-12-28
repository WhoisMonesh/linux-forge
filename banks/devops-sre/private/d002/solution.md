```bash
grep -n 'LEGACY_DRIFT_D002' /usr/local/bin/mem-report.sh
sed -i 's|LEGACY_DRIFT_D002|free -h|g' /usr/local/bin/mem-report.sh
chmod +x /usr/local/bin/mem-report.sh
ls -l /usr/local/bin/mem-report.sh && head -n 25 /usr/local/bin/mem-report.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/mem-report.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
