Inspect `/etc/nftables.d/bridge.nft` first to locate the drifted setting. Update the line so it enforces `table inet bridge_filter` without deleting the rest of the file.
