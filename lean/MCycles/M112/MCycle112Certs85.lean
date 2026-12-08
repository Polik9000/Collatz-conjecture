import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 336..339
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_336 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_336 = true := by
  decide +kernel

theorem certs112_337 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_337 = true := by
  decide +kernel

theorem certs112_338 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_338 = true := by
  decide +kernel

theorem certs112_339 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_339 = true := by
  decide +kernel

end Collatz
