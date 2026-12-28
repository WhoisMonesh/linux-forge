Inspect `/etc/vault/policies/ing.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/ing/*` without deleting the rest of the file.
