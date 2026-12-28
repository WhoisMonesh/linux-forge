```bash
grep -n 'LEGACY_DRIFT_NW063' /etc/coredns/conf.d/gamma.corefile
sed -i 's|LEGACY_DRIFT_NW063|gamma.local:53|g' /etc/coredns/conf.d/gamma.corefile
cat /etc/coredns/conf.d/gamma.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/gamma.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
