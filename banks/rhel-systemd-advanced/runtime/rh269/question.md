# udev Device Rule: ci (udev)

Configuration drift was detected during routine verification for **`udev Device Rule: ci (udev)`**. A full configuration file is already staged at **`/etc/udev/rules.d/99-ci.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/udev/rules.d/99-ci.rules` and remediate the misconfigured/drifted setting so that it enforces **`ID_SERIAL}=="ci"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
