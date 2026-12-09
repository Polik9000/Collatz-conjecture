import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1036..1039
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1036 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1036 = true := by
  decide +kernel

theorem certs112_1037 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1037 = true := by
  decide +kernel

theorem certs112_1038 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1038 = true := by
  decide +kernel

theorem certs112_1039 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1039 = true := by
  decide +kernel

end Collatz
