```bash
grep -n 'LEGACY_DRIFT_NW087' /etc/coredns/conf.d/flare.corefile
sed -i 's|LEGACY_DRIFT_NW087|flare.local:53|g' /etc/coredns/conf.d/flare.corefile
cat /etc/coredns/conf.d/flare.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/flare.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
