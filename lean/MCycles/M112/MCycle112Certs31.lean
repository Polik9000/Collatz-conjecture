import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 120..123
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_120 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_120 = true := by
  decide +kernel

theorem certs112_121 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_121 = true := by
  decide +kernel

theorem certs112_122 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_122 = true := by
  decide +kernel

theorem certs112_123 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_123 = true := by
  decide +kernel

end Collatz
