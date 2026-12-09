import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1016..1019
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1016 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1016 = true := by
  decide +kernel

theorem certs112_1017 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1017 = true := by
  decide +kernel

theorem certs112_1018 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1018 = true := by
  decide +kernel

theorem certs112_1019 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1019 = true := by
  decide +kernel

end Collatz
