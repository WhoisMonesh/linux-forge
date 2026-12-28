# udev Device Rule: boot (udev)

Configuration drift was detected during routine verification for **`udev Device Rule: boot (udev)`**. A full configuration file is already staged at **`/etc/udev/rules.d/99-boot.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/udev/rules.d/99-boot.rules` and remediate the misconfigured/drifted setting so that it enforces **`ID_SERIAL}=="boot"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
