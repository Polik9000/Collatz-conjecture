import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 80..83
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_80 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_80 = true := by
  decide +kernel

theorem certs112_81 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_81 = true := by
  decide +kernel

theorem certs112_82 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_82 = true := by
  decide +kernel

theorem certs112_83 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_83 = true := by
  decide +kernel

end Collatz
