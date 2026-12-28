```bash
grep -n 'LEGACY_DRIFT_NW079' /etc/coredns/conf.d/core.corefile
sed -i 's|LEGACY_DRIFT_NW079|core.local:53|g' /etc/coredns/conf.d/core.corefile
cat /etc/coredns/conf.d/core.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/core.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
