       identification division.
       program-id. perform-through-but-good.
       environment division.
       data division.
       working-storage section.
       01 ws-balance pic s9(5)v99 value 100.00.
       01 ws-amount pic 9(5)v99 value 140.00.
       01 ws-account-frozen pic X value "N".
       procedure division.
       0000-main.
           perform 1000-withdraw thru 1000-withdraw-exit.
           stop run.
       1000-withdraw.
           display "The user is attempting to withdraw funds".
           if ws-account-frozen not = "N"
               display "Account is frozen"
               go to 1000-withdraw-exit
           end-if.
           
           if ws-amount > ws-balance
               display "The user is out of money, my dude"
               go to 1000-withdraw-exit
           end-if.

           subtract ws-amount from ws-balance.
           display "The balance of the user is now " ws-balance.
       1000-withdraw-exit.
           exit.
       
