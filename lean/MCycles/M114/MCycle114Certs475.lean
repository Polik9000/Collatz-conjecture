import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1896..1899
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1896 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1896 = true := by
  decide +kernel

theorem certs114_1897 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1897 = true := by
  decide +kernel

theorem certs114_1898 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1898 = true := by
  decide +kernel

theorem certs114_1899 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1899 = true := by
  decide +kernel

end Collatz
