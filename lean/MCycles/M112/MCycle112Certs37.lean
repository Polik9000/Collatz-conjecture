import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 144..147
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_144 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_144 = true := by
  decide +kernel

theorem certs112_145 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_145 = true := by
  decide +kernel

theorem certs112_146 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_146 = true := by
  decide +kernel

theorem certs112_147 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_147 = true := by
  decide +kernel

end Collatz
