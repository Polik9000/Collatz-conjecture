import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 572..575
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_572 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_572 = true := by
  decide +kernel

theorem certs112_573 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_573 = true := by
  decide +kernel

theorem certs112_574 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_574 = true := by
  decide +kernel

theorem certs112_575 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_575 = true := by
  decide +kernel

end Collatz
