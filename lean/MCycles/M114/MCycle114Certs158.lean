import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 628..631
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_628 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_628 = true := by
  decide +kernel

theorem certs114_629 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_629 = true := by
  decide +kernel

theorem certs114_630 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_630 = true := by
  decide +kernel

theorem certs114_631 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_631 = true := by
  decide +kernel

end Collatz
