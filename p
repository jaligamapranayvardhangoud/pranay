import urllib.request

# Download Tiny Shakespeare (~1.1 MB, single .txt file)
url = "https://raw.githubusercontent.com/karpathy/char-rnn/master/data/tinyshakespeare/input.txt"
urllib.request.urlretrieve(url, "input.txt")

with open("input.txt", "r", encoding="utf-8") as f:
    text = f.read()

print(f"Total characters in dataset: {len(text):,}")
print(f"Unique characters (our 'vocabulary'): {len(set(text))}")
print("-" * 60)
print("First 500 characters:")
print("-" * 60)
print(text[:500])
