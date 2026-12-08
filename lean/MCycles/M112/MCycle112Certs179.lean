import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 712..715
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_712 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_712 = true := by
  decide +kernel

theorem certs112_713 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_713 = true := by
  decide +kernel

theorem certs112_714 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_714 = true := by
  decide +kernel

theorem certs112_715 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_715 = true := by
  decide +kernel

end Collatz
