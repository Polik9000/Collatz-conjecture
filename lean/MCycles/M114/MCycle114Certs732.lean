import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2924..2927
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2924 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2924 = true := by
  decide +kernel

theorem certs114_2925 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2925 = true := by
  decide +kernel

theorem certs114_2926 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2926 = true := by
  decide +kernel

theorem certs114_2927 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2927 = true := by
  decide +kernel

end Collatz
