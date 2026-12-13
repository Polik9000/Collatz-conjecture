import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 936..939
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_936 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_936 = true := by
  decide +kernel

theorem certs114_937 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_937 = true := by
  decide +kernel

theorem certs114_938 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_938 = true := by
  decide +kernel

theorem certs114_939 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_939 = true := by
  decide +kernel

end Collatz
