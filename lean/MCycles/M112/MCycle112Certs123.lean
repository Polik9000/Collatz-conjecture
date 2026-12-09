import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 488..491
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_488 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_488 = true := by
  decide +kernel

theorem certs112_489 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_489 = true := by
  decide +kernel

theorem certs112_490 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_490 = true := by
  decide +kernel

theorem certs112_491 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_491 = true := by
  decide +kernel

end Collatz
