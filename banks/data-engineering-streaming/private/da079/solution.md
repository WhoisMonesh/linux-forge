```bash
grep -n 'LEGACY_DRIFT_DA079' /opt/data/spark/run-cart.sh
sed -i 's|LEGACY_DRIFT_DA079|--name cart-job|g' /opt/data/spark/run-cart.sh
chmod +x /opt/data/spark/run-cart.sh
ls -l /opt/data/spark/run-cart.sh && head -n 25 /opt/data/spark/run-cart.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-cart.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
