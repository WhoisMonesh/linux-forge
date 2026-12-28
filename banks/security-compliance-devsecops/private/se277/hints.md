Inspect `/etc/vault/policies/dns.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/dns/*` without deleting the rest of the file.
