import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 180..183
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_180 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_180 = true := by
  decide +kernel

theorem certs112_181 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_181 = true := by
  decide +kernel

theorem certs112_182 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_182 = true := by
  decide +kernel

theorem certs112_183 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_183 = true := by
  decide +kernel

end Collatz
