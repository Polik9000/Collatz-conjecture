import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 924..927
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_924 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_924 = true := by
  decide +kernel

theorem certs112_925 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_925 = true := by
  decide +kernel

theorem certs112_926 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_926 = true := by
  decide +kernel

theorem certs112_927 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_927 = true := by
  decide +kernel

end Collatz
