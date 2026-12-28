# udev Device Rule: kiosk (udev)

Configuration drift was detected during routine verification for **`udev Device Rule: kiosk (udev)`**. A full configuration file is already staged at **`/etc/udev/rules.d/99-kiosk.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/udev/rules.d/99-kiosk.rules` and remediate the misconfigured/drifted setting so that it enforces **`ID_SERIAL}=="kiosk"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
