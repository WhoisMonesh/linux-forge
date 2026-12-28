# Fix Apache Invalid Directive Syntax (files)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-files.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
