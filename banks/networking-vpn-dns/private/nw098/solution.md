```bash
grep -n 'LEGACY_DRIFT_NW098' /etc/coredns/conf.d/jet.corefile
sed -i 's|LEGACY_DRIFT_NW098|jet.local:53|g' /etc/coredns/conf.d/jet.corefile
cat /etc/coredns/conf.d/jet.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/jet.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
