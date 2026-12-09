import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 40..43
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_40 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_40 = true := by
  decide +kernel

theorem certs112_41 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_41 = true := by
  decide +kernel

theorem certs112_42 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_42 = true := by
  decide +kernel

theorem certs112_43 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_43 = true := by
  decide +kernel

end Collatz
