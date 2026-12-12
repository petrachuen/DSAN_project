import nltk
from nltk.corpus import stopwords

# Download the stopwords dataset (only needed once)
nltk.download('stopwords')

# Load into a set for faster lookup
stop_words = set(stopwords.words('english'))

nltk.download('words')
from nltk.corpus import words

english = set(w.lower() for w in words.words())

with open("test.txt", "r", encoding="utf-8") as file:
    content = file.read()

words = (content.split())
wordsClean1 = []
for w in words:
    if (w.lower() not in stop_words) and (len(w) > 2) and (w in english):
        wordsClean1.append(w)

print(wordsClean1)