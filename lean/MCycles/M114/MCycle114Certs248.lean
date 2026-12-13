import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 988..991
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_988 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_988 = true := by
  decide +kernel

theorem certs114_989 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_989 = true := by
  decide +kernel

theorem certs114_990 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_990 = true := by
  decide +kernel

theorem certs114_991 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_991 = true := by
  decide +kernel

end Collatz
