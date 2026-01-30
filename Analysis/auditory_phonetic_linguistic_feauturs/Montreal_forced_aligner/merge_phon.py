import sys
import csv

# Clean and remove trailing digits from the code
def clean_code(code):
    return ''.join([c for c in code.strip() if not c.isdigit()])  # Strip whitespace and remove trailing digits

# Read the dictionary file into a dictionary
def read_dictionary(file_path):
    dictionary = {}
    with open(file_path, 'r') as dict_file:
        reader = csv.reader(dict_file, delimiter='\t')
        for row in reader:
            key = clean_code(row[0])
            values = list(map(float, row[1:]))
            dictionary[key] = values
    return dictionary

# Merge the data read from stdin with the dictionary
def merge_data(dict_file):
    dictionary = read_dictionary(dict_file)
    
    input_stream = sys.stdin
    output_stream = sys.stdout
    
    reader = csv.reader(input_stream, delimiter='\t')
    writer = csv.writer(output_stream, delimiter='\t')

    for row in reader:
        key = clean_code(row[1])  # Clean the code to ignore trailing digits and strip spaces
        if key in dictionary:
            row[1] = clean_code(row[1])  # Clean the second column output
            merged_row = row + dictionary[key]
            writer.writerow(merged_row)
        else:
            print(f"Error: No mapping found for code '{row[1]}'", file=sys.stderr)
            row[1] = clean_code(row[1])  # Clean the second column output even if no mapping found
            writer.write(row)

# Specify the dictionary file path
dict_file = 'phon_mapping.txt'

# Call the function to merge the files
if __name__ == "__main__":
    merge_data(dict_file)
