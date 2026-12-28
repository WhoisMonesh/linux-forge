# udev Device Rule: file (udev)

Configuration drift was detected during routine verification for **`udev Device Rule: file (udev)`**. A full configuration file is already staged at **`/etc/udev/rules.d/99-file.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/udev/rules.d/99-file.rules` and remediate the misconfigured/drifted setting so that it enforces **`ID_SERIAL}=="file"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
