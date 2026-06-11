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

    content = re.sub(r'double\s+screenWidth\s*=\s*380\.0;', 'double screenWidth = MediaQuery.of(context).size.width * 0.9;', content)
    content = re.sub(r'double\s+screenHeight\s*=\s*650\.0;', 'double screenHeight = MediaQuery.of(context).size.height * 0.75;', content)
    
    # Safely remove FittedBox
    idx = 0
    while True:
        idx = content.find('FittedBox(fit: BoxFit.contain, child: Container(', idx)
        if idx == -1:
            break
        end_fb = find_matching_paren(content, idx + 9)
        if end_fb == -1:
            idx += 10
            continue
            
        inner_start = content.find('Container(', idx)
        inner_end = find_matching_paren(content, inner_start + 9)
        
        inner_container = content[inner_start:inner_end+1]
        
        content = content[:idx] + inner_container + content[end_fb+1:]
        idx = idx + len(inner_container)

    # Fix GestureDetector wrapping PositionedCardFinal
    idx = 0
    while True:
        match = re.search(r'GestureDetector\(\s*onTap:\s*(.*?),\s*child:\s*Align\(\s*alignment:\s*Alignment\.center,\s*child:\s*PositionedCardFinal\(', content[idx:])
        if not match:
            break
        
        start_gd = idx + match.start()
        end_gd = find_matching_paren(content, start_gd + 15)
        
        if end_gd == -1:
            idx = start_gd + 10
            continue
            
        ontap_code = match.group(1)
        
        new_prefix = f'Align(\n                                  alignment: Alignment.center,\n                                  child: PositionedCardFinal(\n                                      onTap: {ontap_code},'
        original_prefix_len = match.end() - match.start()
        new_prefix_len = len(new_prefix)
        
        content = content[:start_gd] + new_prefix + content[idx + match.end():]
        end_gd = end_gd - original_prefix_len + new_prefix_len
        
        content = content[:end_gd] + content[end_gd+1:]
        idx = start_gd + new_prefix_len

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
