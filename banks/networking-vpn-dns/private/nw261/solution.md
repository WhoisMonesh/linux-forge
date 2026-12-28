```bash
grep -n 'LEGACY_DRIFT_NW261' /etc/nftables.d/drift.nft
sed -i 's|LEGACY_DRIFT_NW261|table inet drift_filter|g' /etc/nftables.d/drift.nft
cat /etc/nftables.d/drift.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/drift.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
