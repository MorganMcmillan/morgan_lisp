(local libs [(require "stdlib.global")
             (require "stdlib.operators")
             (require "stdlib.numbers")
             (require "stdlib.pair")
             (require "stdlib.builtins")
             (require "stdlib.string")
             math])

(local env {})

(for [i 1 (length libs)]
  (local lib (. libs i))
  (collect [k v (pairs lib) &into env] k v))

{: env :macros (require "stdlib.macros")}
