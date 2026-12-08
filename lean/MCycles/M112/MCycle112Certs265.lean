import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1056..1059
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1056 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1056 = true := by
  decide +kernel

theorem certs112_1057 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1057 = true := by
  decide +kernel

theorem certs112_1058 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1058 = true := by
  decide +kernel

theorem certs112_1059 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1059 = true := by
  decide +kernel

end Collatz
