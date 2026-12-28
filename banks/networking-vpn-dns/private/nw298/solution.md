```bash
grep -n 'LEGACY_DRIFT_NW298' /etc/nftables.d/origin.nft
sed -i 's|LEGACY_DRIFT_NW298|table inet origin_filter|g' /etc/nftables.d/origin.nft
cat /etc/nftables.d/origin.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/origin.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
