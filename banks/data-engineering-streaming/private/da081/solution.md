```bash
grep -n 'LEGACY_DRIFT_DA081' /opt/data/spark/run-cert.sh
sed -i 's|LEGACY_DRIFT_DA081|--name cert-job|g' /opt/data/spark/run-cert.sh
chmod +x /opt/data/spark/run-cert.sh
ls -l /opt/data/spark/run-cert.sh && head -n 25 /opt/data/spark/run-cert.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-cert.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
