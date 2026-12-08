import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 324..327
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_324 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_324 = true := by
  decide +kernel

theorem certs112_325 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_325 = true := by
  decide +kernel

theorem certs112_326 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_326 = true := by
  decide +kernel

theorem certs112_327 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_327 = true := by
  decide +kernel

end Collatz
