       identification division.
       program-id. read-csv.
       environment division.
       input-output section.
       file-control.
           select csv-file assign to "titanic.csv"
           organization is line sequential.
       data division.
       file section.
      * the next section is file description 
       fd csv-file.
       01 csv-record pic x(2056).
       working-storage section.
       01 ws-csv-line pic x(2056).
       01 ws-eof-flag pic 9 value 0.
           88 eof value 1.
           88 not-eof value 0.
       procedure division.
           open input csv-file.
           perform until eof
               read csv-file
               at end set eof in ws-eof-flag to true
               not at end
               move csv-record to ws-csv-line
               display function trim(ws-csv-line)
               end-read
           end-perform
           close csv-file.
           stop run.
