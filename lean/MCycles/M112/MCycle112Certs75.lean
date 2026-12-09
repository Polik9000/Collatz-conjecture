import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 296..299
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_296 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_296 = true := by
  decide +kernel

theorem certs112_297 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_297 = true := by
  decide +kernel

theorem certs112_298 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_298 = true := by
  decide +kernel

theorem certs112_299 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_299 = true := by
  decide +kernel

end Collatz
