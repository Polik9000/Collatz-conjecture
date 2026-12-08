import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 844..847
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_844 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_844 = true := by
  decide +kernel

theorem certs112_845 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_845 = true := by
  decide +kernel

theorem certs112_846 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_846 = true := by
  decide +kernel

theorem certs112_847 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_847 = true := by
  decide +kernel

end Collatz
