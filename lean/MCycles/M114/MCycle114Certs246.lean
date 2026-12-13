import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 980..983
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_980 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_980 = true := by
  decide +kernel

theorem certs114_981 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_981 = true := by
  decide +kernel

theorem certs114_982 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_982 = true := by
  decide +kernel

theorem certs114_983 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_983 = true := by
  decide +kernel

end Collatz
