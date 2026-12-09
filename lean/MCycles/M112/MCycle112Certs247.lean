import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 984..987
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_984 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_984 = true := by
  decide +kernel

theorem certs112_985 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_985 = true := by
  decide +kernel

theorem certs112_986 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_986 = true := by
  decide +kernel

theorem certs112_987 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_987 = true := by
  decide +kernel

end Collatz
