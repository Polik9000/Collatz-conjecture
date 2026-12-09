import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 716..719
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_716 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_716 = true := by
  decide +kernel

theorem certs112_717 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_717 = true := by
  decide +kernel

theorem certs112_718 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_718 = true := by
  decide +kernel

theorem certs112_719 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_719 = true := by
  decide +kernel

end Collatz
