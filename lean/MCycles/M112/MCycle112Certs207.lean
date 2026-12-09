import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 824..827
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_824 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_824 = true := by
  decide +kernel

theorem certs112_825 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_825 = true := by
  decide +kernel

theorem certs112_826 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_826 = true := by
  decide +kernel

theorem certs112_827 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_827 = true := by
  decide +kernel

end Collatz
