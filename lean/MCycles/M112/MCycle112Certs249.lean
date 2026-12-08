import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 992..995
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_992 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_992 = true := by
  decide +kernel

theorem certs112_993 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_993 = true := by
  decide +kernel

theorem certs112_994 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_994 = true := by
  decide +kernel

theorem certs112_995 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_995 = true := by
  decide +kernel

end Collatz
