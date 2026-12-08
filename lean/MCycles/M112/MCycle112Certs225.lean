import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 896..899
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_896 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_896 = true := by
  decide +kernel

theorem certs112_897 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_897 = true := by
  decide +kernel

theorem certs112_898 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_898 = true := by
  decide +kernel

theorem certs112_899 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_899 = true := by
  decide +kernel

end Collatz
