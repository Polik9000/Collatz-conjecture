import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 148..151
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_148 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_148 = true := by
  decide +kernel

theorem certs112_149 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_149 = true := by
  decide +kernel

theorem certs112_150 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_150 = true := by
  decide +kernel

theorem certs112_151 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_151 = true := by
  decide +kernel

end Collatz
