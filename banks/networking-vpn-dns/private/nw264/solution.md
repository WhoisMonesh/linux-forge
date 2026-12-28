```bash
grep -n 'LEGACY_DRIFT_NW264' /etc/nftables.d/ember.nft
sed -i 's|LEGACY_DRIFT_NW264|table inet ember_filter|g' /etc/nftables.d/ember.nft
cat /etc/nftables.d/ember.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/ember.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
