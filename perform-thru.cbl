       identification division.
       program-id. perform-through.
       environment division.
       data division.
       working-storage section.
       01 counter pic 9(2) value 0.
       procedure division.
       main.
           perform para-1 through para-4.
           stop run.
       para-1.
           display "We're in para-1 and counter is " counter.
       para-1-exit. exit.
       
       para-2.
           add 1 to counter.
           display "We're in para-2 and counter is " counter.

       para-3.
           add 1 to counter.
           display "We're in para-3 and counter is " counter.

       para-4.
           add 1 to counter.
           display "We're in para-4 and counter is " counter.
