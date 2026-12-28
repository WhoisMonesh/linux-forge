# nftables Firewall Table for nova

Configuration drift was detected during routine verification for **`nftables Firewall Table for nova`**. A full configuration file is already staged at **`/etc/nftables.d/nova.nft`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nftables.d/nova.nft` and remediate the misconfigured/drifted setting so that it enforces **`table inet nova_filter`**.
- Preserve the rest of the existing file structure and verify the change before grading.
