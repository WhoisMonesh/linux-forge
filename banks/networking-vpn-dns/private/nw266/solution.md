```bash
grep -n 'LEGACY_DRIFT_NW266' /etc/nftables.d/fiber.nft
sed -i 's|LEGACY_DRIFT_NW266|table inet fiber_filter|g' /etc/nftables.d/fiber.nft
cat /etc/nftables.d/fiber.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/fiber.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
