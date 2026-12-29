# [On-Call Handoff] Non-Root Dockerfile for php-fpm

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Previous on-call escalated **Non-Root Dockerfile for php-fpm** (`C008`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/dockerfiles/php-fpm/Dockerfile`
- **Goal:** Ensure **`FROM php:8.3-fpm-alpine`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/dockerfiles/php-fpm/Dockerfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
