import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1028..1031
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1028 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1028 = true := by
  decide +kernel

theorem certs112_1029 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1029 = true := by
  decide +kernel

theorem certs112_1030 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1030 = true := by
  decide +kernel

theorem certs112_1031 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1031 = true := by
  decide +kernel

end Collatz
