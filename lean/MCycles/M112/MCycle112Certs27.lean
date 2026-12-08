import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 104..107
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_104 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_104 = true := by
  decide +kernel

theorem certs112_105 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_105 = true := by
  decide +kernel

theorem certs112_106 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_106 = true := by
  decide +kernel

theorem certs112_107 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_107 = true := by
  decide +kernel

end Collatz
