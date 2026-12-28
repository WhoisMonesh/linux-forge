```bash
grep -n 'LEGACY_DRIFT_NW097' /etc/coredns/conf.d/jade.corefile
sed -i 's|LEGACY_DRIFT_NW097|jade.local:53|g' /etc/coredns/conf.d/jade.corefile
cat /etc/coredns/conf.d/jade.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/jade.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
