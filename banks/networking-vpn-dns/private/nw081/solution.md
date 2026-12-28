```bash
grep -n 'LEGACY_DRIFT_NW081' /etc/coredns/conf.d/drift.corefile
sed -i 's|LEGACY_DRIFT_NW081|drift.local:53|g' /etc/coredns/conf.d/drift.corefile
cat /etc/coredns/conf.d/drift.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/drift.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
