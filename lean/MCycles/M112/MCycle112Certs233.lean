import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 928..931
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_928 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_928 = true := by
  decide +kernel

theorem certs112_929 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_929 = true := by
  decide +kernel

theorem certs112_930 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_930 = true := by
  decide +kernel

theorem certs112_931 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_931 = true := by
  decide +kernel

end Collatz
