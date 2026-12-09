import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 504..507
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_504 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_504 = true := by
  decide +kernel

theorem certs112_505 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_505 = true := by
  decide +kernel

theorem certs112_506 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_506 = true := by
  decide +kernel

theorem certs112_507 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_507 = true := by
  decide +kernel

end Collatz
