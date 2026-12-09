import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 368..371
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_368 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_368 = true := by
  decide +kernel

theorem certs112_369 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_369 = true := by
  decide +kernel

theorem certs112_370 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_370 = true := by
  decide +kernel

theorem certs112_371 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_371 = true := by
  decide +kernel

end Collatz
