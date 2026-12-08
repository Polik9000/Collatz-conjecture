import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1012..1015
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1012 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1012 = true := by
  decide +kernel

theorem certs112_1013 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1013 = true := by
  decide +kernel

theorem certs112_1014 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1014 = true := by
  decide +kernel

theorem certs112_1015 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1015 = true := by
  decide +kernel

end Collatz
