```bash
grep -n 'LEGACY_DRIFT_NW265' /etc/nftables.d/falcon.nft
sed -i 's|LEGACY_DRIFT_NW265|table inet falcon_filter|g' /etc/nftables.d/falcon.nft
cat /etc/nftables.d/falcon.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/falcon.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
