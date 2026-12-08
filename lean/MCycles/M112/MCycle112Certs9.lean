import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 32..35
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_32 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_32 = true := by
  decide +kernel

theorem certs112_33 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_33 = true := by
  decide +kernel

theorem certs112_34 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_34 = true := by
  decide +kernel

theorem certs112_35 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_35 = true := by
  decide +kernel

end Collatz
