import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 956..959
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_956 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_956 = true := by
  decide +kernel

theorem certs112_957 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_957 = true := by
  decide +kernel

theorem certs112_958 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_958 = true := by
  decide +kernel

theorem certs112_959 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_959 = true := by
  decide +kernel

end Collatz
