import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 744..747
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_744 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_744 = true := by
  decide +kernel

theorem certs113_745 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_745 = true := by
  decide +kernel

theorem certs113_746 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_746 = true := by
  decide +kernel

theorem certs113_747 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_747 = true := by
  decide +kernel

end Collatz
