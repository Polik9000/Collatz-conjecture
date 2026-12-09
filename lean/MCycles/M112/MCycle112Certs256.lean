import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1020..1023
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1020 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1020 = true := by
  decide +kernel

theorem certs112_1021 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1021 = true := by
  decide +kernel

theorem certs112_1022 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1022 = true := by
  decide +kernel

theorem certs112_1023 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1023 = true := by
  decide +kernel

end Collatz
