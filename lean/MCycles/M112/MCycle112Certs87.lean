import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 344..347
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_344 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_344 = true := by
  decide +kernel

theorem certs112_345 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_345 = true := by
  decide +kernel

theorem certs112_346 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_346 = true := by
  decide +kernel

theorem certs112_347 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_347 = true := by
  decide +kernel

end Collatz
