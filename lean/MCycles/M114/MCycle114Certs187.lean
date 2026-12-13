import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 744..747
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_744 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_744 = true := by
  decide +kernel

theorem certs114_745 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_745 = true := by
  decide +kernel

theorem certs114_746 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_746 = true := by
  decide +kernel

theorem certs114_747 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_747 = true := by
  decide +kernel

end Collatz
