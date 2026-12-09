import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1100..1103
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1100 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1100 = true := by
  decide +kernel

theorem certs112_1101 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1101 = true := by
  decide +kernel

theorem certs112_1102 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1102 = true := by
  decide +kernel

theorem certs112_1103 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1103 = true := by
  decide +kernel

end Collatz
