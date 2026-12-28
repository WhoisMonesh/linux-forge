```bash
grep -n 'LEGACY_DRIFT_ST153' /etc/exports.d/dns.exports
sed -i 's|LEGACY_DRIFT_ST153|/srv/nfs/dns|g' /etc/exports.d/dns.exports
cat /etc/exports.d/dns.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/dns.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
