import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 612..615
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_612 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_612 = true := by
  decide +kernel

theorem certs112_613 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_613 = true := by
  decide +kernel

theorem certs112_614 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_614 = true := by
  decide +kernel

theorem certs112_615 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_615 = true := by
  decide +kernel

end Collatz
