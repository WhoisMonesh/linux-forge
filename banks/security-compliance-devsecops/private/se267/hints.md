Inspect `/etc/vault/policies/cert.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/cert/*` without deleting the rest of the file.
