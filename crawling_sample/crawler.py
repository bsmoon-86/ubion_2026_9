"""샘플 사이트 크롤러 (app.py를 먼저 실행한 뒤, 다른 터미널에서 실행)"""
import csv
import time
from urllib.parse import urljoin

import requests
from bs4 import BeautifulSoup

BASE_URL = "http://127.0.0.1:5000/"


def get_soup(url):
    response = requests.get(url, timeout=5)
    response.raise_for_status()  # 404, 500 등이면 여기서 오류 발생
    return BeautifulSoup(response.text, "html.parser")


def crawl_news():
    """'다음' 링크가 없어질 때까지 목록을 넘기며 상세 본문까지 수집"""
    rows = []
    url = BASE_URL
    while url:
        soup = get_soup(url)
        for item in soup.select("li.news-item"):
            link = urljoin(url, item.select_one("a.title")["href"])
            detail = get_soup(link)
            paragraphs = [p.get_text(strip=True) for p in detail.select(".content p")]
            rows.append({
                "category": item.select_one(".category").get_text(strip=True),
                "title": item.select_one("a.title").get_text(strip=True),
                "date": item.select_one(".date").get_text(strip=True),
                "writer": detail.select_one(".writer").get_text(strip=True),
                "paragraph_count": len(paragraphs),
                "content": "\n".join(paragraphs),
                "url": link,
            })
            time.sleep(0.1)  # 서버에 부담을 주지 않도록 요청 간격 두기
        next_link = soup.select_one("a.next")
        url = urljoin(url, next_link["href"]) if next_link else None
    return rows


def crawl_stocks():
    """표를 읽고 '48,200', '+1.25%' 같은 문자열을 숫자로 변환"""
    soup = get_soup(urljoin(BASE_URL, "stocks"))
    rows = []
    for tr in soup.select("#stock-table tbody tr"):
        code, name, price, change, volume = [td.get_text(strip=True) for td in tr.select("td")]
        rows.append({
            "code": code,
            "name": name,
            "price": int(price.replace(",", "")),
            "change": float(change.rstrip("%")),
            "volume": int(volume.replace(",", "")),
        })
    return rows


def save_csv(filename, rows):
    # utf-8-sig: 엑셀에서 열어도 한글이 깨지지 않음
    with open(filename, "w", newline="", encoding="utf-8-sig") as f:
        writer = csv.DictWriter(f, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)
    print(f"{filename}: {len(rows)}건 저장")


if __name__ == "__main__":
    save_csv("news.csv", crawl_news())
    save_csv("stocks.csv", crawl_stocks())
