import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 728..731
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_728 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_728 = true := by
  decide +kernel

theorem certs112_729 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_729 = true := by
  decide +kernel

theorem certs112_730 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_730 = true := by
  decide +kernel

theorem certs112_731 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_731 = true := by
  decide +kernel

end Collatz
