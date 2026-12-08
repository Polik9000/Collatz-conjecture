import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 628..631
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_628 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_628 = true := by
  decide +kernel

theorem certs112_629 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_629 = true := by
  decide +kernel

theorem certs112_630 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_630 = true := by
  decide +kernel

theorem certs112_631 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_631 = true := by
  decide +kernel

end Collatz
