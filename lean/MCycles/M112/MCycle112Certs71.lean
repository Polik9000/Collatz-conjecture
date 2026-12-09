import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 280..283
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_280 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_280 = true := by
  decide +kernel

theorem certs112_281 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_281 = true := by
  decide +kernel

theorem certs112_282 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_282 = true := by
  decide +kernel

theorem certs112_283 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_283 = true := by
  decide +kernel

end Collatz
