import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 724..727
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_724 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_724 = true := by
  decide +kernel

theorem certs112_725 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_725 = true := by
  decide +kernel

theorem certs112_726 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_726 = true := by
  decide +kernel

theorem certs112_727 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_727 = true := by
  decide +kernel

end Collatz
