import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 884..887
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_884 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_884 = true := by
  decide +kernel

theorem certs112_885 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_885 = true := by
  decide +kernel

theorem certs112_886 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_886 = true := by
  decide +kernel

theorem certs112_887 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_887 = true := by
  decide +kernel

end Collatz
