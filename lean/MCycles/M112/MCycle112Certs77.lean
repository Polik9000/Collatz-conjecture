import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 304..307
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_304 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_304 = true := by
  decide +kernel

theorem certs112_305 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_305 = true := by
  decide +kernel

theorem certs112_306 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_306 = true := by
  decide +kernel

theorem certs112_307 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_307 = true := by
  decide +kernel

end Collatz
