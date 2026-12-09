import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 232..235
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_232 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_232 = true := by
  decide +kernel

theorem certs112_233 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_233 = true := by
  decide +kernel

theorem certs112_234 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_234 = true := by
  decide +kernel

theorem certs112_235 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_235 = true := by
  decide +kernel

end Collatz
