import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 356..359
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_356 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_356 = true := by
  decide +kernel

theorem certs112_357 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_357 = true := by
  decide +kernel

theorem certs112_358 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_358 = true := by
  decide +kernel

theorem certs112_359 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_359 = true := by
  decide +kernel

end Collatz
