import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2832..2835
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2832 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2832 = true := by
  decide +kernel

theorem certs114_2833 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2833 = true := by
  decide +kernel

theorem certs114_2834 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2834 = true := by
  decide +kernel

theorem certs114_2835 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2835 = true := by
  decide +kernel

end Collatz
