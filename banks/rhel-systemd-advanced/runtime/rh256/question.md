# udev Device Rule: auto (udev)

Configuration drift was detected during routine verification for **`udev Device Rule: auto (udev)`**. A full configuration file is already staged at **`/etc/udev/rules.d/99-auto.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/udev/rules.d/99-auto.rules` and remediate the misconfigured/drifted setting so that it enforces **`ID_SERIAL}=="auto"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
