import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 816..819
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_816 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_816 = true := by
  decide +kernel

theorem certs112_817 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_817 = true := by
  decide +kernel

theorem certs112_818 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_818 = true := by
  decide +kernel

theorem certs112_819 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_819 = true := by
  decide +kernel

end Collatz
