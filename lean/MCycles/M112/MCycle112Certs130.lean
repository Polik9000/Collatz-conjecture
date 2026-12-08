import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 516..519
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_516 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_516 = true := by
  decide +kernel

theorem certs112_517 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_517 = true := by
  decide +kernel

theorem certs112_518 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_518 = true := by
  decide +kernel

theorem certs112_519 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_519 = true := by
  decide +kernel

end Collatz
