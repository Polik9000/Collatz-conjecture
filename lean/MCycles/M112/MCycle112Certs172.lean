import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 684..687
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_684 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_684 = true := by
  decide +kernel

theorem certs112_685 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_685 = true := by
  decide +kernel

theorem certs112_686 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_686 = true := by
  decide +kernel

theorem certs112_687 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_687 = true := by
  decide +kernel

end Collatz
