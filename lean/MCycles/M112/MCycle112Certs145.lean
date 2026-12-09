import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 576..579
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_576 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_576 = true := by
  decide +kernel

theorem certs112_577 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_577 = true := by
  decide +kernel

theorem certs112_578 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_578 = true := by
  decide +kernel

theorem certs112_579 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_579 = true := by
  decide +kernel

end Collatz
