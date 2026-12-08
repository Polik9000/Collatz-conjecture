import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 892..895
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_892 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_892 = true := by
  decide +kernel

theorem certs112_893 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_893 = true := by
  decide +kernel

theorem certs112_894 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_894 = true := by
  decide +kernel

theorem certs112_895 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_895 = true := by
  decide +kernel

end Collatz
