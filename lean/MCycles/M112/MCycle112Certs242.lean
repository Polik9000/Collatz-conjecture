import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 964..967
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_964 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_964 = true := by
  decide +kernel

theorem certs112_965 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_965 = true := by
  decide +kernel

theorem certs112_966 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_966 = true := by
  decide +kernel

theorem certs112_967 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_967 = true := by
  decide +kernel

end Collatz
