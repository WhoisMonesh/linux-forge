# udev Device Rule: key (udev)

Configuration drift was detected during routine verification for **`udev Device Rule: key (udev)`**. A full configuration file is already staged at **`/etc/udev/rules.d/99-key.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/udev/rules.d/99-key.rules` and remediate the misconfigured/drifted setting so that it enforces **`ID_SERIAL}=="key"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
