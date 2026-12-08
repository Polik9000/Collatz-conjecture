import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 740..743
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_740 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_740 = true := by
  decide +kernel

theorem certs112_741 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_741 = true := by
  decide +kernel

theorem certs112_742 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_742 = true := by
  decide +kernel

theorem certs112_743 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_743 = true := by
  decide +kernel

end Collatz
