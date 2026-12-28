```bash
grep -n 'LEGACY_DRIFT_NW287' /etc/nftables.d/meadow.nft
sed -i 's|LEGACY_DRIFT_NW287|table inet meadow_filter|g' /etc/nftables.d/meadow.nft
cat /etc/nftables.d/meadow.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/meadow.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
