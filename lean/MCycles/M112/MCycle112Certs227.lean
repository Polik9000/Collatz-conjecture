import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 904..907
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_904 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_904 = true := by
  decide +kernel

theorem certs112_905 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_905 = true := by
  decide +kernel

theorem certs112_906 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_906 = true := by
  decide +kernel

theorem certs112_907 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_907 = true := by
  decide +kernel

end Collatz
