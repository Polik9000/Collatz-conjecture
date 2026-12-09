import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 772..775
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_772 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_772 = true := by
  decide +kernel

theorem certs112_773 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_773 = true := by
  decide +kernel

theorem certs112_774 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_774 = true := by
  decide +kernel

theorem certs112_775 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_775 = true := by
  decide +kernel

end Collatz
