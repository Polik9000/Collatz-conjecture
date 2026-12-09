import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 56..59
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_56 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_56 = true := by
  decide +kernel

theorem certs112_57 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_57 = true := by
  decide +kernel

theorem certs112_58 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_58 = true := by
  decide +kernel

theorem certs112_59 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_59 = true := by
  decide +kernel

end Collatz
