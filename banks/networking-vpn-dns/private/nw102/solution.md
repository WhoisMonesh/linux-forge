```bash
grep -n 'LEGACY_DRIFT_NW102' /etc/coredns/conf.d/lattice.corefile
sed -i 's|LEGACY_DRIFT_NW102|lattice.local:53|g' /etc/coredns/conf.d/lattice.corefile
cat /etc/coredns/conf.d/lattice.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/lattice.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
