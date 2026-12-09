import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 748..751
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_748 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_748 = true := by
  decide +kernel

theorem certs112_749 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_749 = true := by
  decide +kernel

theorem certs112_750 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_750 = true := by
  decide +kernel

theorem certs112_751 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_751 = true := by
  decide +kernel

end Collatz
