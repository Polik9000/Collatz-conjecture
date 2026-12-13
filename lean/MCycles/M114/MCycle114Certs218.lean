import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 868..871
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_868 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_868 = true := by
  decide +kernel

theorem certs114_869 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_869 = true := by
  decide +kernel

theorem certs114_870 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_870 = true := by
  decide +kernel

theorem certs114_871 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_871 = true := by
  decide +kernel

end Collatz
