import os
import re

directory = r"c:\shopping applicatiton\lib"

pattern = re.compile(r'Image\.network\(\s*([^,]+)(,\s*[^\)]+)?\s*\)')

def add_error_builder(match):
    full_match = match.group(0)
    if 'errorBuilder' in full_match:
        return full_match
    # Get the inner arguments
    args = match.group(1)
    if match.group(2):
        args += match.group(2)
        
    return f'Image.network({args}, errorBuilder: (c, e, s) => const Icon(Icons.image, color: Colors.grey))'

for root, dirs, files in os.walk(directory):
    for file in files:
        if file.endswith('.dart'):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
                
            new_content = pattern.sub(add_error_builder, content)
            
            if content != new_content:
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                print(f"Updated {filepath}")
