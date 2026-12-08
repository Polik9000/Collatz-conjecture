import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 68..71
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_68 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_68 = true := by
  decide +kernel

theorem certs112_69 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_69 = true := by
  decide +kernel

theorem certs112_70 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_70 = true := by
  decide +kernel

theorem certs112_71 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_71 = true := by
  decide +kernel

end Collatz
