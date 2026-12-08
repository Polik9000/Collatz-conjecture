import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 352..355
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_352 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_352 = true := by
  decide +kernel

theorem certs112_353 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_353 = true := by
  decide +kernel

theorem certs112_354 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_354 = true := by
  decide +kernel

theorem certs112_355 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_355 = true := by
  decide +kernel

end Collatz
