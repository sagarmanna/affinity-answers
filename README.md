

Question 1: Python Web Scraper for mdcomputers.in

Objective:
Extract product information (name, price, link) from mdcomputers.in for a user-provided search term.

How I Thought About It:

* The problem requires taking input from a user and fetching dynamic content from a website.
* I considered the need to handle spaces or special characters in search terms.
* I identified the need to locate product information accurately on the page.
* I decided structured output (like JSON) would make it easy to read and reuse.
* I thought about handling errors gracefully, such as empty results or missing information.

Approach in Words:

1. Accept a search term and prepare it for URL usage.
2. Fetch the search results page from mdcomputers.in.
3. Parse the page to find products and extract key details.
4. Store and output the data in a structured format for readability and reuse.

---

Question 2: SQL Database Questions (RFAM)

a) Count of Acacia Plant Types

* I focused on filtering the taxonomy table where genus = 'Acacia'.
* Counting the entries would give the number of Acacia types.

b) Wheat Type with the Longest DNA Sequence

* I realized I needed to join the sequence table with taxonomy to get species information.
* Aggregating sequence lengths by species allows finding the maximum.
* Sorting the aggregated lengths helps identify which wheat species has the longest DNA sequence.

c) Paginated List of Families with DNA Length > 1,000,000

* I needed to join family and sequence tables.
* Grouping by family ensures correct calculation of maximum DNA length per family.
* Filtering families with sequences longer than 1,000,000 reduces results to relevant entries.
* Pagination logic ensures fetching the 9th page with 15 results per page.

Reasoning:

* Joining and grouping tables is essential for relational data.
* Aggregation functions help in calculating maxima.
* Pagination is a practical consideration for handling large datasets.
* The approach demonstrates structured thinking in database querying.

---

Question 3: Shell Script for S&P 500 Companies

Objective:
Fetch and output company name, location, and founding year from a CSV URL, sorted by founding year.

How I Thought About It:

* The problem requires fetching a CSV from the web and processing it without loading it into a programming environment.
* I considered command-line tools that can extract and manipulate text efficiently.
* Sorting the output by founding year would give a meaningful chronological order.

Approach in Words:

1. Download the CSV file from the URL.
2. Extract only the columns needed: company name, location, founding year.
3. Sort the output by founding year to create a chronological list.

Reasoning:

* Using shell commands provides a quick, lightweight, and practical solution.
* Parsing and sorting in the shell avoids unnecessary complexity.
* This approach demonstrates efficiency and command-line problem-solving skills.


