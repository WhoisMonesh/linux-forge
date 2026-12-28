```bash
grep -n 'LEGACY_DRIFT_NW280' /etc/nftables.d/kite.nft
sed -i 's|LEGACY_DRIFT_NW280|table inet kite_filter|g' /etc/nftables.d/kite.nft
cat /etc/nftables.d/kite.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/kite.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
