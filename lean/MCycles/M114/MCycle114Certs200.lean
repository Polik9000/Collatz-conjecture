import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 796..799
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_796 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_796 = true := by
  decide +kernel

theorem certs114_797 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_797 = true := by
  decide +kernel

theorem certs114_798 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_798 = true := by
  decide +kernel

theorem certs114_799 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_799 = true := by
  decide +kernel

end Collatz
