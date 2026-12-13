import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2920..2923
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2920 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2920 = true := by
  decide +kernel

theorem certs114_2921 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2921 = true := by
  decide +kernel

theorem certs114_2922 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2922 = true := by
  decide +kernel

theorem certs114_2923 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2923 = true := by
  decide +kernel

end Collatz
