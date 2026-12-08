import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1008..1011
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1008 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1008 = true := by
  decide +kernel

theorem certs112_1009 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1009 = true := by
  decide +kernel

theorem certs112_1010 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1010 = true := by
  decide +kernel

theorem certs112_1011 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1011 = true := by
  decide +kernel

end Collatz
