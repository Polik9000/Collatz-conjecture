import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1024..1027
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1024 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1024 = true := by
  decide +kernel

theorem certs112_1025 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1025 = true := by
  decide +kernel

theorem certs112_1026 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1026 = true := by
  decide +kernel

theorem certs112_1027 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1027 = true := by
  decide +kernel

end Collatz
