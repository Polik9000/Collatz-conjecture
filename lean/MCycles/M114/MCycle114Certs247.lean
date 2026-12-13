import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 984..987
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_984 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_984 = true := by
  decide +kernel

theorem certs114_985 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_985 = true := by
  decide +kernel

theorem certs114_986 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_986 = true := by
  decide +kernel

theorem certs114_987 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_987 = true := by
  decide +kernel

end Collatz
