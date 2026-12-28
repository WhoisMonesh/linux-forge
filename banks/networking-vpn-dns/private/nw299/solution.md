```bash
grep -n 'LEGACY_DRIFT_NW299' /etc/nftables.d/oxide.nft
sed -i 's|LEGACY_DRIFT_NW299|table inet oxide_filter|g' /etc/nftables.d/oxide.nft
cat /etc/nftables.d/oxide.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/oxide.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
