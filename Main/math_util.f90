        SUBROUTINE norm(input, output)

        IMPLICIT NONE

        REAL :: input(3)
        REAL :: output

        output = SQRT(input(1)**2.0d0+input(2)**2.0d0+input(3)**2.0d0)

        END SUBROUTINE

        SUBROUTINE dot(vec1, vec2, output)

        REAL, INTENT(IN) :: vec1(3), vec2(3)
        REAL, INTENT(OUT) :: output

        output = vec1(1)*vec2(1) + vec1(2)*vec2(2) + vec1(3)*vec2(3)

        END SUBROUTINE

        SUBROUTINE cross(vec1, vec2, vec3)
        
        REAL, INTENT(IN) :: vec1(3), vec2(3)
        REAL, INTENT(OUT) ::  vec3(3)

        vec3(1) = vec1(2)*vec2(3)-vec1(3)*vec2(2)
        vec3(2) = vec1(3)*vec2(1)-vec1(1)*vec2(3)
        vec3(3) = vec1(1)*vec2(2)-vec1(2)*vec2(1)

        END SUBROUTINE
