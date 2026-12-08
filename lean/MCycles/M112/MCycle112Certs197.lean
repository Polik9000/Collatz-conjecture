import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 784..787
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_784 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_784 = true := by
  decide +kernel

theorem certs112_785 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_785 = true := by
  decide +kernel

theorem certs112_786 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_786 = true := by
  decide +kernel

theorem certs112_787 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_787 = true := by
  decide +kernel

end Collatz
