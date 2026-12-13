import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 876..879
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_876 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_876 = true := by
  decide +kernel

theorem certs114_877 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_877 = true := by
  decide +kernel

theorem certs114_878 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_878 = true := by
  decide +kernel

theorem certs114_879 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_879 = true := by
  decide +kernel

end Collatz
