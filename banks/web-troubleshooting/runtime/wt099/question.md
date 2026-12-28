# Fix Apache Invalid Directive Syntax (dashboard)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-dashboard.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
