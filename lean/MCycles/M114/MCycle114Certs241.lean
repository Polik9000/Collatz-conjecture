import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 960..963
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_960 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_960 = true := by
  decide +kernel

theorem certs114_961 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_961 = true := by
  decide +kernel

theorem certs114_962 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_962 = true := by
  decide +kernel

theorem certs114_963 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_963 = true := by
  decide +kernel

end Collatz
