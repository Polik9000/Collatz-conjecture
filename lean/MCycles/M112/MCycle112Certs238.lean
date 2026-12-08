import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 948..951
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_948 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_948 = true := by
  decide +kernel

theorem certs112_949 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_949 = true := by
  decide +kernel

theorem certs112_950 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_950 = true := by
  decide +kernel

theorem certs112_951 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_951 = true := by
  decide +kernel

end Collatz
