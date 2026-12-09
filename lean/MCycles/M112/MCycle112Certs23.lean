import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 88..91
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_88 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_88 = true := by
  decide +kernel

theorem certs112_89 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_89 = true := by
  decide +kernel

theorem certs112_90 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_90 = true := by
  decide +kernel

theorem certs112_91 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_91 = true := by
  decide +kernel

end Collatz
