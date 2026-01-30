import sys
import csv

def filter_rows():
    input_stream = sys.stdin
    output_stream = sys.stdout
    
    reader = csv.reader(input_stream, delimiter='\t')
    writer = csv.writer(output_stream, delimiter='\t')
    
    for row in reader:
        if len(row) >= 5 and 'phones' in row[2]:
#         if len(row) >= 5 and 'phones' in row[2] and row[3].strip():
            field_3 = row[3].strip() if row[3].strip() else '_'
            writer.writerow([row[4],field_3])
            

# Call the function to start processing
if __name__ == "__main__":
    filter_rows()
