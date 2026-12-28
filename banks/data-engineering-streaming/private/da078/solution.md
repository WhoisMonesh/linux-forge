```bash
grep -n 'LEGACY_DRIFT_DA078' /opt/data/spark/run-calc.sh
sed -i 's|LEGACY_DRIFT_DA078|--name calc-job|g' /opt/data/spark/run-calc.sh
chmod +x /opt/data/spark/run-calc.sh
ls -l /opt/data/spark/run-calc.sh && head -n 25 /opt/data/spark/run-calc.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-calc.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
