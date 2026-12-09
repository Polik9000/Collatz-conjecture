import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 160..163
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_160 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_160 = true := by
  decide +kernel

theorem certs112_161 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_161 = true := by
  decide +kernel

theorem certs112_162 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_162 = true := by
  decide +kernel

theorem certs112_163 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_163 = true := by
  decide +kernel

end Collatz
