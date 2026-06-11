import os
import re

directories = [
    r'c:\Users\DEV PARMAR\Downloads\the_tarot_guru-master\the_tarot_guru-master\lib\main_screens\spread\osho_designs',
    r'c:\Users\DEV PARMAR\Downloads\the_tarot_guru-master\the_tarot_guru-master\lib\main_screens\spread\rider_designs'
]

for d in directories:
    if os.path.exists(d):
        for filename in os.listdir(d):
            if filename.endswith('.dart'):
                filepath = os.path.join(d, filename)
                with open(filepath, 'r', encoding='utf-8') as f:
                    content = f.read()
                
                # Replace two consecutive commas (with optional whitespace between) with a single comma
                new_content = re.sub(r',\s*,', ',', content)
                
                if new_content != content:
                    with open(filepath, 'w', encoding='utf-8') as f:
                        f.write(new_content)
                    print(f"Fixed commas in {filepath}")
