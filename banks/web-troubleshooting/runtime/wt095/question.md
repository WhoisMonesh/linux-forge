# Fix Apache Invalid Directive Syntax (checkout)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-checkout.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
