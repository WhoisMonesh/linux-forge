```bash
grep -n 'LEGACY_DRIFT_NW085' /etc/coredns/conf.d/falcon.corefile
sed -i 's|LEGACY_DRIFT_NW085|falcon.local:53|g' /etc/coredns/conf.d/falcon.corefile
cat /etc/coredns/conf.d/falcon.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/falcon.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
