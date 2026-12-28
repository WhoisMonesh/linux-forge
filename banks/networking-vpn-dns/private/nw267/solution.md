```bash
grep -n 'LEGACY_DRIFT_NW267' /etc/nftables.d/flare.nft
sed -i 's|LEGACY_DRIFT_NW267|table inet flare_filter|g' /etc/nftables.d/flare.nft
cat /etc/nftables.d/flare.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/flare.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
