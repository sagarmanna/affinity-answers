import requests
from bs4 import BeautifulSoup
import json

def fetch_products(search_term):
    search_term = search_term.replace(" ", "+")
    url = f"https://mdcomputers.in/?route=product/search&search={search_term}"
    headers = {"User-Agent": "Mozilla/5.0"}
    response = requests.get(url, headers=headers)
    if response.status_code != 200:
        print("Failed to fetch page.")
        return []
    soup = BeautifulSoup(response.text, "html.parser")
    products = []
    product_elements = soup.select(".product-layout")
    for elem in product_elements:
        name = elem.select_one(".caption a").get_text(strip=True)
        price = elem.select_one(".price").get_text(strip=True) if elem.select_one(".price") else "N/A"
        link = elem.select_one(".caption a")["href"]
        products.append({"name": name, "price": price, "link": link})
    return products

if __name__ == "__main__":
    term = input("Enter search term: ")
    result = fetch_products(term)
    print(json.dumps(result, indent=2))