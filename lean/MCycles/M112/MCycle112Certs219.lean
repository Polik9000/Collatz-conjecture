import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 872..875
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_872 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_872 = true := by
  decide +kernel

theorem certs112_873 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_873 = true := by
  decide +kernel

theorem certs112_874 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_874 = true := by
  decide +kernel

theorem certs112_875 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_875 = true := by
  decide +kernel

end Collatz
