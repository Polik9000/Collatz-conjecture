import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 768..771
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_768 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_768 = true := by
  decide +kernel

theorem certs113_769 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_769 = true := by
  decide +kernel

theorem certs113_770 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_770 = true := by
  decide +kernel

theorem certs113_771 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_771 = true := by
  decide +kernel

end Collatz
