```bash
grep -n 'LEGACY_DRIFT_D010' /usr/local/bin/cert-expiry.sh
sed -i 's|LEGACY_DRIFT_D010|openssl x509|g' /usr/local/bin/cert-expiry.sh
chmod +x /usr/local/bin/cert-expiry.sh
ls -l /usr/local/bin/cert-expiry.sh && head -n 25 /usr/local/bin/cert-expiry.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/cert-expiry.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
