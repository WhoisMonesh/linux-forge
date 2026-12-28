```bash
grep -n 'LEGACY_DRIFT_NW249' /etc/nftables.d/apex.nft
sed -i 's|LEGACY_DRIFT_NW249|table inet apex_filter|g' /etc/nftables.d/apex.nft
cat /etc/nftables.d/apex.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/apex.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
