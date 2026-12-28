# udev Device Rule: bus (udev)

Configuration drift was detected during routine verification for **`udev Device Rule: bus (udev)`**. A full configuration file is already staged at **`/etc/udev/rules.d/99-bus.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/udev/rules.d/99-bus.rules` and remediate the misconfigured/drifted setting so that it enforces **`ID_SERIAL}=="bus"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
