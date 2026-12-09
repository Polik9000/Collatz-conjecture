import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 996..999
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_996 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_996 = true := by
  decide +kernel

theorem certs112_997 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_997 = true := by
  decide +kernel

theorem certs112_998 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_998 = true := by
  decide +kernel

theorem certs112_999 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_999 = true := by
  decide +kernel

end Collatz
