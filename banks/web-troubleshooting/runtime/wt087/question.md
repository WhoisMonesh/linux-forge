# Fix Apache Invalid Directive Syntax (auth)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-auth.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
