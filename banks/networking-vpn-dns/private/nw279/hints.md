Inspect `/etc/nftables.d/kernel.nft` first to locate the drifted setting. Update the line so it enforces `table inet kernel_filter` without deleting the rest of the file.
