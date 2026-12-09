import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 868..871
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_868 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_868 = true := by
  decide +kernel

theorem certs112_869 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_869 = true := by
  decide +kernel

theorem certs112_870 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_870 = true := by
  decide +kernel

theorem certs112_871 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_871 = true := by
  decide +kernel

end Collatz
