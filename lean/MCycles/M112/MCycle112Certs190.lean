import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 756..759
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_756 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_756 = true := by
  decide +kernel

theorem certs112_757 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_757 = true := by
  decide +kernel

theorem certs112_758 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_758 = true := by
  decide +kernel

theorem certs112_759 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_759 = true := by
  decide +kernel

end Collatz
