#!/bin/bash

csvcut -c3 results.csv -K1 | awk '{x+=$1; x2+=$1^2; x3+=$1^3; x4+=$1^4; n++}
    END {
        mean=x/n
        m2=x2/n - mean^2          # variance
        m3=x3/n - 3*mean*x2/n + 2*mean^3
        m4=x4/n - 4*mean*x3/n + 6*mean^2*x2/n - 3*mean^4
        skew=m3/m2^1.5
        kurt=m4/m2^2 - 3
        bc=(skew^2 + 1) / (kurt + 3)  # >0.555 suggests bimodal
        print "BC:", bc
    }'