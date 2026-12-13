import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2856..2859
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2856 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2856 = true := by
  decide +kernel

theorem certs114_2857 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2857 = true := by
  decide +kernel

theorem certs114_2858 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2858 = true := by
  decide +kernel

theorem certs114_2859 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2859 = true := by
  decide +kernel

end Collatz
