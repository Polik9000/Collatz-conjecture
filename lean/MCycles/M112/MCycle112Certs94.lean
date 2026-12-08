import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 372..375
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_372 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_372 = true := by
  decide +kernel

theorem certs112_373 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_373 = true := by
  decide +kernel

theorem certs112_374 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_374 = true := by
  decide +kernel

theorem certs112_375 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_375 = true := by
  decide +kernel

end Collatz
