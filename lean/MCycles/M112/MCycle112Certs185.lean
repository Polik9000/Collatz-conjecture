import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 736..739
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_736 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_736 = true := by
  decide +kernel

theorem certs112_737 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_737 = true := by
  decide +kernel

theorem certs112_738 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_738 = true := by
  decide +kernel

theorem certs112_739 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_739 = true := by
  decide +kernel

end Collatz
