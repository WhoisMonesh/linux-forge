Inspect `/etc/nftables.d/core.nft` first to locate the drifted setting. Update the line so it enforces `table inet core_filter` without deleting the rest of the file.
