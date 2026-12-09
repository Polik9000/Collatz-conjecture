import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 752..755
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_752 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_752 = true := by
  decide +kernel

theorem certs112_753 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_753 = true := by
  decide +kernel

theorem certs112_754 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_754 = true := by
  decide +kernel

theorem certs112_755 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_755 = true := by
  decide +kernel

end Collatz
