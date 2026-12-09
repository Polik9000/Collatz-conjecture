import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 976..979
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_976 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_976 = true := by
  decide +kernel

theorem certs112_977 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_977 = true := by
  decide +kernel

theorem certs112_978 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_978 = true := by
  decide +kernel

theorem certs112_979 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_979 = true := by
  decide +kernel

end Collatz
