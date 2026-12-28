# Fix Apache Invalid Directive Syntax (flags)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-flags.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
