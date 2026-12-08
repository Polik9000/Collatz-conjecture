import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 888..891
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_888 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_888 = true := by
  decide +kernel

theorem certs112_889 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_889 = true := by
  decide +kernel

theorem certs112_890 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_890 = true := by
  decide +kernel

theorem certs112_891 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_891 = true := by
  decide +kernel

end Collatz
