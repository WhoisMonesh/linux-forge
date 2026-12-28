# Fix Apache Invalid Directive Syntax (cart)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-cart.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
