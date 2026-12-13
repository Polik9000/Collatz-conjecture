import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 848..851
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_848 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_848 = true := by
  decide +kernel

theorem certs114_849 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_849 = true := by
  decide +kernel

theorem certs114_850 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_850 = true := by
  decide +kernel

theorem certs114_851 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_851 = true := by
  decide +kernel

end Collatz
