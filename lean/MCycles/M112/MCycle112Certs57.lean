import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 224..227
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_224 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_224 = true := by
  decide +kernel

theorem certs112_225 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_225 = true := by
  decide +kernel

theorem certs112_226 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_226 = true := by
  decide +kernel

theorem certs112_227 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_227 = true := by
  decide +kernel

end Collatz
