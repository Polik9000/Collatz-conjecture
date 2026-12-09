import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 332..335
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_332 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_332 = true := by
  decide +kernel

theorem certs112_333 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_333 = true := by
  decide +kernel

theorem certs112_334 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_334 = true := by
  decide +kernel

theorem certs112_335 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_335 = true := by
  decide +kernel

end Collatz
