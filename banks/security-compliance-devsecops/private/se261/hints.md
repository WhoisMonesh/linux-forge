Inspect `/etc/vault/policies/boot.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/boot/*` without deleting the rest of the file.
