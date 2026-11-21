       identification division.
       program-id. sqrt-guess.
       environment division.
       data division.
       working-storage section.
       01 first-guess pic 9(2)V9(6) value 1.
       01 quotient-one pic 9(2)V9(6).
       01 mid-result pic 9(2)V9(6).
       01 candidate-num pic 9(2)V9(2) value 2.00.
       01 final-output pic 9(2)V9(6).
       01 iter pic 9(2) value 0.
       01 max-iter pic 9(2) value 10.

       procedure division.
       main.
           perform until iter >= max-iter
           add 1 to iter
           perform newton-step
           display "iter=" iter " guess=" final-output
           move final-output to first-guess
           end-perform
           stop run.
           
       newton-step.
           divide candidate-num by first-guess giving quotient-one.
           add first-guess to quotient-one giving mid-result.
           divide mid-result by 2 giving final-output.
       