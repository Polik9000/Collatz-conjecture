import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 256..259
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_256 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_256 = true := by
  decide +kernel

theorem certs112_257 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_257 = true := by
  decide +kernel

theorem certs112_258 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_258 = true := by
  decide +kernel

theorem certs112_259 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_259 = true := by
  decide +kernel

end Collatz
