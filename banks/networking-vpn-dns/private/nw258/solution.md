```bash
grep -n 'LEGACY_DRIFT_NW258' /etc/nftables.d/comet.nft
sed -i 's|LEGACY_DRIFT_NW258|table inet comet_filter|g' /etc/nftables.d/comet.nft
cat /etc/nftables.d/comet.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/comet.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
