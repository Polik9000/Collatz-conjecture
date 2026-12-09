import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 676..679
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_676 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_676 = true := by
  decide +kernel

theorem certs112_677 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_677 = true := by
  decide +kernel

theorem certs112_678 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_678 = true := by
  decide +kernel

theorem certs112_679 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_679 = true := by
  decide +kernel

end Collatz
