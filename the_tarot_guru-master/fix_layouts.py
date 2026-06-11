import os
import re

def find_matching_paren(s, start_idx):
    count = 0
    for i in range(start_idx, len(s)):
        if s[i] == '(':
            count += 1
        elif s[i] == ')':
            count -= 1
            if count == 0:
                return i
    return -1

def process_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    original = content
    
    # 1. Replace screenWidth and screenHeight assignments with logical coordinates
    content = re.sub(r'double\s+screenWidth\s*=\s*MediaQuery\.of\(context\)\.size\.width.*?;', 'double screenWidth = 380.0;', content)
    content = re.sub(r'double\s+screenHeight\s*=\s*MediaQuery\.of\(context\)\.size\.height.*?;', 'double screenHeight = 650.0;', content)

    # 2. Find Container( ... width: screenWidth, height: screenHeight ... ) and wrap in FittedBox
    # We will look for "Container(" and then check if it contains width: screenWidth, height: screenHeight before the matching )
    
    idx = 0
    while True:
        idx = content.find('Container(', idx)
        if idx == -1:
            break
        
        end_idx = find_matching_paren(content, idx + 9)
        if end_idx == -1:
            idx += 10
            continue
            
        container_body = content[idx:end_idx+1]
        
        # Check if it has both width: screenWidth and height: screenHeight
        if re.search(r'width:\s*screenWidth\s*,', container_body) and \
           re.search(r'height:\s*screenHeight\s*,', container_body):
            
            # Found the target container!
            # Wrap it in FittedBox
            replacement = f'FittedBox(fit: BoxFit.contain, child: {container_body})'
            content = content[:idx] + replacement + content[end_idx+1:]
            
            # Move idx past the replacement
            idx = idx + len(replacement)
        else:
            idx += 10

    if original != content:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Updated: {filepath}")

directories = [
    r'c:\Users\DEV PARMAR\Downloads\the_tarot_guru-master\the_tarot_guru-master\lib\main_screens\spread\osho_designs',
    r'c:\Users\DEV PARMAR\Downloads\the_tarot_guru-master\the_tarot_guru-master\lib\main_screens\spread\rider_designs'
]

for d in directories:
    if os.path.exists(d):
        for filename in os.listdir(d):
            if filename.endswith('.dart'):
                filepath = os.path.join(d, filename)
                process_file(filepath)
