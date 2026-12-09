import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 540..543
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_540 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_540 = true := by
  decide +kernel

theorem certs112_541 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_541 = true := by
  decide +kernel

theorem certs112_542 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_542 = true := by
  decide +kernel

theorem certs112_543 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_543 = true := by
  decide +kernel

end Collatz
