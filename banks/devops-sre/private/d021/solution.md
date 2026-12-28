```bash
grep -n 'LEGACY_DRIFT_D021' /usr/local/bin/lvm-check.sh
sed -i 's|LEGACY_DRIFT_D021|lvs|g' /usr/local/bin/lvm-check.sh
chmod +x /usr/local/bin/lvm-check.sh
ls -l /usr/local/bin/lvm-check.sh && head -n 25 /usr/local/bin/lvm-check.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/lvm-check.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
