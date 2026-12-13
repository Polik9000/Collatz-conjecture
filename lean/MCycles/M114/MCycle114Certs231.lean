import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 920..923
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_920 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_920 = true := by
  decide +kernel

theorem certs114_921 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_921 = true := by
  decide +kernel

theorem certs114_922 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_922 = true := by
  decide +kernel

theorem certs114_923 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_923 = true := by
  decide +kernel

end Collatz
