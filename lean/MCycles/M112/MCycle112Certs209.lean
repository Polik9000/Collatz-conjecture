import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 832..835
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_832 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_832 = true := by
  decide +kernel

theorem certs112_833 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_833 = true := by
  decide +kernel

theorem certs112_834 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_834 = true := by
  decide +kernel

theorem certs112_835 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_835 = true := by
  decide +kernel

end Collatz
