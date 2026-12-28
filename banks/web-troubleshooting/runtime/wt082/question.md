# Fix Apache Invalid Directive Syntax (admin)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-admin.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
