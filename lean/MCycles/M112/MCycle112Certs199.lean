import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 792..795
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_792 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_792 = true := by
  decide +kernel

theorem certs112_793 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_793 = true := by
  decide +kernel

theorem certs112_794 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_794 = true := by
  decide +kernel

theorem certs112_795 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_795 = true := by
  decide +kernel

end Collatz
