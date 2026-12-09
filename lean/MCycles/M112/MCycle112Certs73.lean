import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 288..291
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_288 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_288 = true := by
  decide +kernel

theorem certs112_289 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_289 = true := by
  decide +kernel

theorem certs112_290 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_290 = true := by
  decide +kernel

theorem certs112_291 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_291 = true := by
  decide +kernel

end Collatz
