import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1032..1035
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1032 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1032 = true := by
  decide +kernel

theorem certs112_1033 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1033 = true := by
  decide +kernel

theorem certs112_1034 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1034 = true := by
  decide +kernel

theorem certs112_1035 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1035 = true := by
  decide +kernel

end Collatz
