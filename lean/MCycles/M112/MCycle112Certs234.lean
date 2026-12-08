import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 932..935
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_932 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_932 = true := by
  decide +kernel

theorem certs112_933 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_933 = true := by
  decide +kernel

theorem certs112_934 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_934 = true := by
  decide +kernel

theorem certs112_935 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_935 = true := by
  decide +kernel

end Collatz
