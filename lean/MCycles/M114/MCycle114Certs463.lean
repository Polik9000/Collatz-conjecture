import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1848..1851
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1848 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1848 = true := by
  decide +kernel

theorem certs114_1849 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1849 = true := by
  decide +kernel

theorem certs114_1850 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1850 = true := by
  decide +kernel

theorem certs114_1851 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1851 = true := by
  decide +kernel

end Collatz
