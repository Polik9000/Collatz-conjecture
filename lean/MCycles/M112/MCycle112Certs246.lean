import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 980..983
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_980 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_980 = true := by
  decide +kernel

theorem certs112_981 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_981 = true := by
  decide +kernel

theorem certs112_982 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_982 = true := by
  decide +kernel

theorem certs112_983 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_983 = true := by
  decide +kernel

end Collatz
