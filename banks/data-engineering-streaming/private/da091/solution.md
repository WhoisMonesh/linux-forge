```bash
grep -n 'LEGACY_DRIFT_DA091' /opt/data/spark/run-dns.sh
sed -i 's|LEGACY_DRIFT_DA091|--name dns-job|g' /opt/data/spark/run-dns.sh
chmod +x /opt/data/spark/run-dns.sh
ls -l /opt/data/spark/run-dns.sh && head -n 25 /opt/data/spark/run-dns.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-dns.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
