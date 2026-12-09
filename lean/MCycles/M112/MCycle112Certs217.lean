import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 864..867
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_864 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_864 = true := by
  decide +kernel

theorem certs112_865 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_865 = true := by
  decide +kernel

theorem certs112_866 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_866 = true := by
  decide +kernel

theorem certs112_867 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_867 = true := by
  decide +kernel

end Collatz
