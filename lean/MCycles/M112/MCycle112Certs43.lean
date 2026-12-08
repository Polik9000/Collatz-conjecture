import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 168..171
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_168 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_168 = true := by
  decide +kernel

theorem certs112_169 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_169 = true := by
  decide +kernel

theorem certs112_170 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_170 = true := by
  decide +kernel

theorem certs112_171 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_171 = true := by
  decide +kernel

end Collatz
