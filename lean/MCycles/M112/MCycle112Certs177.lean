import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 704..707
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_704 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_704 = true := by
  decide +kernel

theorem certs112_705 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_705 = true := by
  decide +kernel

theorem certs112_706 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_706 = true := by
  decide +kernel

theorem certs112_707 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_707 = true := by
  decide +kernel

end Collatz
