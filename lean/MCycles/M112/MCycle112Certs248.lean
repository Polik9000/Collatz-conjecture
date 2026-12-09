import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 988..991
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_988 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_988 = true := by
  decide +kernel

theorem certs112_989 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_989 = true := by
  decide +kernel

theorem certs112_990 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_990 = true := by
  decide +kernel

theorem certs112_991 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_991 = true := by
  decide +kernel

end Collatz
