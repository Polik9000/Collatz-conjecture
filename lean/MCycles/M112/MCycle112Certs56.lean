import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 220..223
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_220 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_220 = true := by
  decide +kernel

theorem certs112_221 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_221 = true := by
  decide +kernel

theorem certs112_222 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_222 = true := by
  decide +kernel

theorem certs112_223 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_223 = true := by
  decide +kernel

end Collatz
