import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 780..783
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_780 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_780 = true := by
  decide +kernel

theorem certs113_781 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_781 = true := by
  decide +kernel

theorem certs113_782 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_782 = true := by
  decide +kernel

theorem certs113_783 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_783 = true := by
  decide +kernel

end Collatz
