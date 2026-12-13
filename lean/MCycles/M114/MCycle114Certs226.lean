import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 900..903
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_900 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_900 = true := by
  decide +kernel

theorem certs114_901 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_901 = true := by
  decide +kernel

theorem certs114_902 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_902 = true := by
  decide +kernel

theorem certs114_903 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_903 = true := by
  decide +kernel

end Collatz
