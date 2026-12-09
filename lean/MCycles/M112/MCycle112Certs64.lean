import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 252..255
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_252 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_252 = true := by
  decide +kernel

theorem certs112_253 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_253 = true := by
  decide +kernel

theorem certs112_254 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_254 = true := by
  decide +kernel

theorem certs112_255 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_255 = true := by
  decide +kernel

end Collatz
