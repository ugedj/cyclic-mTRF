import sys
import csv

def filter_rows():
    input_stream = sys.stdin
    output_stream = sys.stdout
    
    reader = csv.reader(input_stream, delimiter='\t')
    writer = csv.writer(output_stream, delimiter='\t')
    
    for row in reader:
        if len(row) >= 5 and 'word' in row[2] and row[3].strip():
            writer.writerow([row[4]])

# Call the function to start processing
if __name__ == "__main__":
    filter_rows()
