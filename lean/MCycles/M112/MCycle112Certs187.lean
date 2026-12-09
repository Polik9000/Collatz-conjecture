import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 744..747
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_744 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_744 = true := by
  decide +kernel

theorem certs112_745 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_745 = true := by
  decide +kernel

theorem certs112_746 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_746 = true := by
  decide +kernel

theorem certs112_747 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_747 = true := by
  decide +kernel

end Collatz
