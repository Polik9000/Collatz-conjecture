import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 360..363
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_360 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_360 = true := by
  decide +kernel

theorem certs112_361 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_361 = true := by
  decide +kernel

theorem certs112_362 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_362 = true := by
  decide +kernel

theorem certs112_363 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_363 = true := by
  decide +kernel

end Collatz
