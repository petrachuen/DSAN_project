import nltk
from nltk.corpus import stopwords
from nltk.corpus import words

def getWords(inputFiles):
    nltk.download('stopwords')
    stop_words = set(stopwords.words('english'))

    nltk.download('words')
    english = set(w.lower() for w in words.words())

    with open("inputFiles", "r", encoding="utf-8") as file:
        content = file.read()

    words = (content.split())
    wordsClean1 = []
    for w in words:
        if (w.lower() not in stop_words) and (len(w) > 2) and (w in english):
            wordsClean1.append(w)

    