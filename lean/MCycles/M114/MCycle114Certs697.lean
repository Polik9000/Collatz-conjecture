import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2784..2787
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2784 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2784 = true := by
  decide +kernel

theorem certs114_2785 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2785 = true := by
  decide +kernel

theorem certs114_2786 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2786 = true := by
  decide +kernel

theorem certs114_2787 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2787 = true := by
  decide +kernel

end Collatz
