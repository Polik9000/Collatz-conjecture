import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 856..859
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_856 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_856 = true := by
  decide +kernel

theorem certs112_857 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_857 = true := by
  decide +kernel

theorem certs112_858 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_858 = true := by
  decide +kernel

theorem certs112_859 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_859 = true := by
  decide +kernel

end Collatz
