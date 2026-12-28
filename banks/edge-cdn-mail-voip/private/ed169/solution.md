```bash
grep -n 'LEGACY_DRIFT_ED169' /etc/squid/conf.d/grpc.conf
sed -i 's|LEGACY_DRIFT_ED169|allow_grpc|g' /etc/squid/conf.d/grpc.conf
cat /etc/squid/conf.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
