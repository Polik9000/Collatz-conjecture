import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 844..847
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_844 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_844 = true := by
  decide +kernel

theorem certs114_845 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_845 = true := by
  decide +kernel

theorem certs114_846 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_846 = true := by
  decide +kernel

theorem certs114_847 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_847 = true := by
  decide +kernel

end Collatz
