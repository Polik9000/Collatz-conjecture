import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 228..231
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_228 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_228 = true := by
  decide +kernel

theorem certs112_229 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_229 = true := by
  decide +kernel

theorem certs112_230 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_230 = true := by
  decide +kernel

theorem certs112_231 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_231 = true := by
  decide +kernel

end Collatz
