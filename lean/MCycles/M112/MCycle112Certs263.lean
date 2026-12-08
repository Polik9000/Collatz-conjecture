import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1048..1051
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1048 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1048 = true := by
  decide +kernel

theorem certs112_1049 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1049 = true := by
  decide +kernel

theorem certs112_1050 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1050 = true := by
  decide +kernel

theorem certs112_1051 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1051 = true := by
  decide +kernel

end Collatz
