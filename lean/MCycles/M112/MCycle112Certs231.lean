import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 920..923
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_920 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_920 = true := by
  decide +kernel

theorem certs112_921 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_921 = true := by
  decide +kernel

theorem certs112_922 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_922 = true := by
  decide +kernel

theorem certs112_923 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_923 = true := by
  decide +kernel

end Collatz
