import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 616..619
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_616 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_616 = true := by
  decide +kernel

theorem certs112_617 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_617 = true := by
  decide +kernel

theorem certs112_618 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_618 = true := by
  decide +kernel

theorem certs112_619 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_619 = true := by
  decide +kernel

end Collatz
