import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 76..79
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_76 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_76 = true := by
  decide +kernel

theorem certs112_77 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_77 = true := by
  decide +kernel

theorem certs112_78 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_78 = true := by
  decide +kernel

theorem certs112_79 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_79 = true := by
  decide +kernel

end Collatz
