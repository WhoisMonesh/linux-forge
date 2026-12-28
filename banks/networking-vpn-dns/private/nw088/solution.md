```bash
grep -n 'LEGACY_DRIFT_NW088' /etc/coredns/conf.d/forge.corefile
sed -i 's|LEGACY_DRIFT_NW088|forge.local:53|g' /etc/coredns/conf.d/forge.corefile
cat /etc/coredns/conf.d/forge.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/forge.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
