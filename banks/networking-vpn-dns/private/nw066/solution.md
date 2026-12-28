```bash
grep -n 'LEGACY_DRIFT_NW066' /etc/coredns/conf.d/zeta.corefile
sed -i 's|LEGACY_DRIFT_NW066|zeta.local:53|g' /etc/coredns/conf.d/zeta.corefile
cat /etc/coredns/conf.d/zeta.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/zeta.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
