import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 648..651
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_648 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_648 = true := by
  decide +kernel

theorem certs112_649 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_649 = true := by
  decide +kernel

theorem certs112_650 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_650 = true := by
  decide +kernel

theorem certs112_651 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_651 = true := by
  decide +kernel

end Collatz
