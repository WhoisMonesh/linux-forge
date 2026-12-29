# [On-Call Handoff] Add fstab EXT4 Mount Entry #01

Previous on-call escalated **Add fstab EXT4 Mount Entry #01** (`I021`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/fstab.d/mount-01.conf`
- **Goal:** Ensure **`/mnt/store-01`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/fstab.d/mount-01.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
