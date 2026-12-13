import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2836..2839
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2836 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2836 = true := by
  decide +kernel

theorem certs114_2837 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2837 = true := by
  decide +kernel

theorem certs114_2838 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2838 = true := by
  decide +kernel

theorem certs114_2839 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2839 = true := by
  decide +kernel

end Collatz
