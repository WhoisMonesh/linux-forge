```bash
grep -n 'LEGACY_DRIFT_NW076' /etc/coredns/conf.d/cloud.corefile
sed -i 's|LEGACY_DRIFT_NW076|cloud.local:53|g' /etc/coredns/conf.d/cloud.corefile
cat /etc/coredns/conf.d/cloud.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/cloud.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
