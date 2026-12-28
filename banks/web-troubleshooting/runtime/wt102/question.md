# Fix Apache Invalid Directive Syntax (downloads)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-downloads.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
