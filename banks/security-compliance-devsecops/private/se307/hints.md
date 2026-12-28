Inspect `/etc/vault/policies/mail.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/mail/*` without deleting the rest of the file.
