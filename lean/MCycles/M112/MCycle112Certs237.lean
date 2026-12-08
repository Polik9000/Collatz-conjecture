import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 944..947
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_944 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_944 = true := by
  decide +kernel

theorem certs112_945 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_945 = true := by
  decide +kernel

theorem certs112_946 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_946 = true := by
  decide +kernel

theorem certs112_947 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_947 = true := by
  decide +kernel

end Collatz
