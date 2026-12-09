import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 776..779
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_776 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_776 = true := by
  decide +kernel

theorem certs112_777 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_777 = true := by
  decide +kernel

theorem certs112_778 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_778 = true := by
  decide +kernel

theorem certs112_779 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_779 = true := by
  decide +kernel

end Collatz
