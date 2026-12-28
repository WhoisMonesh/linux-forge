```bash
grep -n 'LEGACY_DRIFT_NW300' /etc/nftables.d/peak.nft
sed -i 's|LEGACY_DRIFT_NW300|table inet peak_filter|g' /etc/nftables.d/peak.nft
cat /etc/nftables.d/peak.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/peak.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
