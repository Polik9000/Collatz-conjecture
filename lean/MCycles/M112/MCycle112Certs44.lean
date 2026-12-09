import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 172..175
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_172 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_172 = true := by
  decide +kernel

theorem certs112_173 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_173 = true := by
  decide +kernel

theorem certs112_174 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_174 = true := by
  decide +kernel

theorem certs112_175 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_175 = true := by
  decide +kernel

end Collatz
