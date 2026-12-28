```bash
grep -n 'LEGACY_DRIFT_NW093' /etc/coredns/conf.d/harbor.corefile
sed -i 's|LEGACY_DRIFT_NW093|harbor.local:53|g' /etc/coredns/conf.d/harbor.corefile
cat /etc/coredns/conf.d/harbor.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/harbor.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
