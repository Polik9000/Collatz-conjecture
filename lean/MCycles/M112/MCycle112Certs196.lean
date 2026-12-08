import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 780..783
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_780 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_780 = true := by
  decide +kernel

theorem certs112_781 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_781 = true := by
  decide +kernel

theorem certs112_782 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_782 = true := by
  decide +kernel

theorem certs112_783 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_783 = true := by
  decide +kernel

end Collatz
