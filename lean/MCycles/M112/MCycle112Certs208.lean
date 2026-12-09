import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 828..831
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_828 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_828 = true := by
  decide +kernel

theorem certs112_829 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_829 = true := by
  decide +kernel

theorem certs112_830 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_830 = true := by
  decide +kernel

theorem certs112_831 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_831 = true := by
  decide +kernel

end Collatz
