import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 936..939
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_936 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_936 = true := by
  decide +kernel

theorem certs113_937 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_937 = true := by
  decide +kernel

theorem certs113_938 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_938 = true := by
  decide +kernel

theorem certs113_939 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_939 = true := by
  decide +kernel

end Collatz
