import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 852..855
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_852 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_852 = true := by
  decide +kernel

theorem certs113_853 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_853 = true := by
  decide +kernel

theorem certs113_854 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_854 = true := by
  decide +kernel

theorem certs113_855 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_855 = true := by
  decide +kernel

end Collatz
