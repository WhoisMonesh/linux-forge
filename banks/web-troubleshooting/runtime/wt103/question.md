# Fix Apache Invalid Directive Syntax (email)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-email.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
