import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 852..855
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_852 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_852 = true := by
  decide +kernel

theorem certs112_853 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_853 = true := by
  decide +kernel

theorem certs112_854 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_854 = true := by
  decide +kernel

theorem certs112_855 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_855 = true := by
  decide +kernel

end Collatz
