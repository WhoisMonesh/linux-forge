```bash
grep -n 'LEGACY_DRIFT_NW288' /etc/nftables.d/mercury.nft
sed -i 's|LEGACY_DRIFT_NW288|table inet mercury_filter|g' /etc/nftables.d/mercury.nft
cat /etc/nftables.d/mercury.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/mercury.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
