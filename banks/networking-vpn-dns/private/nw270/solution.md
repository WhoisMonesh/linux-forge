```bash
grep -n 'LEGACY_DRIFT_NW270' /etc/nftables.d/fusion.nft
sed -i 's|LEGACY_DRIFT_NW270|table inet fusion_filter|g' /etc/nftables.d/fusion.nft
cat /etc/nftables.d/fusion.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/fusion.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
