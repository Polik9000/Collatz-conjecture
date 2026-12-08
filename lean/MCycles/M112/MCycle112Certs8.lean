import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 28..31
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_28 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_28 = true := by
  decide +kernel

theorem certs112_29 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_29 = true := by
  decide +kernel

theorem certs112_30 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_30 = true := by
  decide +kernel

theorem certs112_31 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_31 = true := by
  decide +kernel

end Collatz
