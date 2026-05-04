# browser.nvim

- `browser.nvim` is a Neovim extension for browsing the web using Neovim. Instead of using a full fledged web renderer, it uses APIs commonly used by LLMs, to retrieve websites in Markdown format.
- Browser Tabs -> Buffers
- HTML -> Markdown
- With a command `:browser search <string>`: Display a search notification "Searching for <string>...". When the search results arrive, open a picker, like Snacks Picker or Telescope.
- The default key binding for searching is `<leader>is`.
- The picker lists the title and the URL in the main list, and the Markdown content in the preview pane. The Markdown should be syntax highlighted.
- When selecting a link from the picker, it should use a service like Firecrawl or Jina to turn the URL into Markdown. This Markdown should then be opened in a new buffer.
- When clicking Markdown links in the buffer, it should not open the browser like Chrome / Firefox. Instead, it should use Jina / Firecrawl again, to fetch Markdown. It should not replace the current buffer. Instead, it opens a new buffer for the new page.
- The title of the buffer should be the title of the webpage. E.g. the data returned by the search engine.

## Search Engine

- The user should be able to use different search engines.
- [serper.dev](https://serper.dev)
- [Tavily](https://www.tavily.com)
- [Exa](https://exa.ai)
- [Brave Search API](https://brave.com/search/api/)
- [Firecrawl](https://www.firecrawl.dev)

- Example Firecrawl results:

```json
{
  "id": "019df28d-eeee-73e9-a694-2e16949b94a0",
  "startedAt": "2026-05-04T10:34:46.111Z",
  "endedAt": "2026-05-04T10:34:48.141Z",
  "endpoint": "search",
  "formState": {
    "parseFile": null,
    "parseFileMeta": null,
    "extractSetupCompleted": false,
    "urls": [],
    "extractSchema": {
      "type": "object",
      "required": [],
      "properties": {
        "company_mission": {
          "type": "string"
        },
        "supports_sso": {
          "type": "boolean"
        },
        "is_open_source": {
          "type": "boolean"
        },
        "is_in_yc": {
          "type": "boolean"
        }
      }
    },
    "extractPrompt": "Extract the company details, following the schema.",
    "enableWebSearch": false,
    "constrainUrls": false,
    "options": {
      "onlyMainContent": false,
      "parsePDF": true,
      "stealthMode": false,
      "excludeTags": [],
      "includeTags": [],
      "waitFor": "",
      "timeout": "",
      "maxAge": "2 days",
      "ignoreSitemap": false,
      "crawlEntireDomain": false,
      "sitemap": "include",
      "limit": "10",
      "maxDepth": "",
      "excludePaths": [],
      "includePaths": [],
      "includeSubdomains": false,
      "search": "",
      "scrapeContentFromSearchResults": true,
      "timeBasedSearch": "",
      "location": "",
      "prompt": ""
    },
    "formats": [],
    "sources": ["web"],
    "categories": [],
    "jsonSchema": {
      "type": "object",
      "required": [],
      "properties": {
        "company_name": {
          "type": "string"
        },
        "company_description": {
          "type": "string"
        }
      }
    },
    "jsonPrompt": "",
    "queryPrompt": "",
    "agent": {},
    "url": "test",
    "endpoint": "search"
  },
  "status": "success",
  "version": "P5inDy70BUOn8spRgMRA9",
  "isPreview": true,
  "web": [
    {
      "url": "https://www.speedtest.net/",
      "title": "Speedtest by Ookla - The Global Broadband Speed Test",
      "description": "Speedtest is better with the app. Download the Speedtest app for more metrics, video testing, mobile coverage maps, and more. Get it on Google Play.",
      "position": 1
    },
    {
      "url": "https://www.merriam-webster.com/dictionary/test",
      "title": "TEST Definition & Meaning",
      "description": "1. a : a means of testing: such as (1) : something (such as a series of questions or exercises) for measuring the skill, knowledge, intelligence, capacities, ...",
      "position": 2
    },
    {
      "url": "https://link.springer.com/journal/11749",
      "title": "TEST | Springer Nature Link",
      "description": "Journal TEST focuses on cutting-edge research in all areas of Statistics and Probability with significant theoretical, methodological, and applied impact.",
      "position": 3
    },
    {
      "url": "https://en.wikipedia.org/wiki/Test",
      "title": "Test",
      "description": "Test(s), testing, or TEST may refer to: Test (assessment), an educational assessment intended to measure the respondents' knowledge or other abilities ...",
      "position": 4
    },
    {
      "url": "https://fast.com/",
      "title": "Fast.com: Internet Speed Test",
      "description": "How fast is your download speed? In seconds, FAST.com's simple Internet speed test will estimate your ISP speed.",
      "position": 5
    },
    {
      "url": "https://www.youtube.com/shorts/Fo8KEu5-Zm0",
      "title": "Google's Speed Test is LYING to You",
      "description": "Share your videos with friends, family, and the world.",
      "position": 6
    },
    {
      "url": "https://fiber.google.com/speedtest/",
      "title": "Internet Speed Test | Check Broadband Speed",
      "description": "Test your current internet speed, and find out how fast your broadband wi-fi handles uploads and downloads. See Google Fiber plan options for faster ...",
      "position": 7
    },
    {
      "url": "https://dictionary.cambridge.org/us/dictionary/english/test",
      "title": "TEST | definition in the Cambridge English Dictionary",
      "description": "to ask someone a set of questions or give them practical activities to do, in order to measure their knowledge or ability: We will test your strength and ...",
      "position": 8
    },
    {
      "url": "https://implicit.harvard.edu/implicit/takeatest.html",
      "title": "Take a Test",
      "description": "Select an Implicit Association Test (IAT) from a list of possible topics. We'll also ask you (optionally) to report your attitudes or beliefs about these ...",
      "position": 9
    },
    {
      "url": "https://www.av-test.org/en/",
      "title": "AV-TEST | Antivirus & Security Software & AntiMalware Reviews",
      "description": "Provides independent comparative tests and reviews for antivirus software, antimalware tools, and security software for Windows, Mac, and Android.",
      "position": 10
    }
  ],
  "news": [],
  "images": []
}
```

- Example serper.dev results:

```json
{
  "knowledgeGraph": {
    "title": "Google Search",
    "type": "Website",
    "website": "https://google.com/",
    "imageUrl": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmIN-ig-CYut49zgv_OgPnqThWsg2BCotm216cyQrdDuNvi0zzbyEWBA&s=0",
    "description": "Google Search is a search engine provided and operated by Google. Handling more than 3.5 billion searches per day, it has a 92% share of the global search engine market. It is the most-visited website in the world. Additionally, it is the most...",
    "descriptionSource": "Wikipedia",
    "descriptionLink": "https://en.wikipedia.org/wiki/Google_Search",
    "attributes": {
      "Written in": "Python, C, and C++",
      "Category": "Search engine",
      "Date launched": "1998"
    }
  },
  "organic": [
    {
      "title": "Google",
      "link": "https://www.google.com/?gws_rd=ssl",
      "snippet": "Search the world's information, including webpages, images, videos and more. Google has many special features to help you find exactly what you're looking ...",
      "sitelinks": [
        {
          "title": "My Activity",
          "link": "https://myactivity.google.com/"
        },
        {
          "title": "Images",
          "link": "https://images.google.com/"
        },
        {
          "title": "Photos",
          "link": "https://www.google.com/photos/about/"
        },
        {
          "title": "Search",
          "link": "https://www.google.com/search/howsearchworks/"
        }
      ],
      "position": 1
    },
    {
      "title": "Google Search - Stay in the Know with Your Google App",
      "link": "https://www.google.com/search/about/",
      "snippet": "Discover keeps you up to date on all your favorite topics. Follow everything from sports teams and movies to celebrities, hobbies, and more. Plus, you can dive ...",
      "position": 2
    },
    {
      "title": "Google Search Console Tools",
      "link": "https://search.google.com/search-console/about",
      "snippet": "Search Console tools and reports help you measure your site's Search traffic and performance, fix issues, and make your site shine in Google Search results.",
      "position": 3
    },
    {
      "title": "Google Search Help",
      "link": "https://support.google.com/websearch/?hl=en",
      "snippet": "Official Google Search Help Center where you can find tips and tutorials on using Google Search and other answers to frequently asked questions.",
      "position": 4
    },
    {
      "title": "Google Search - Wikipedia",
      "link": "https://en.wikipedia.org/wiki/Google_Search",
      "snippet": "Google Search is a search engine provided and operated by Google. Handling more than 3.5 billion searches per day, it has a 92% share of the global search ...",
      "attributes": {
        "Available in": "149 languages",
        "URL": "www.google.com"
      },
      "position": 5
    },
    {
      "title": "Welcome to My Activity - Google",
      "link": "https://myactivity.google.com/",
      "snippet": "Welcome to My Activity. Data helps make Google services more useful for you. Sign in to review and manage your activity, including things you've searched ...",
      "position": 6
    },
    {
      "title": "Your data in Search - Google Account",
      "link": "https://myaccount.google.com/intro/yourdata/search?hl=en-US",
      "snippet": "Your Search history is saved to your Google Account as part of your Web & App Activity, along with activity from other Google services. Signed-out Search ...",
      "position": 7
    },
    {
      "title": "Google Trends",
      "link": "https://trends.google.com/trends/",
      "snippet": "See how Google Trends is being used across the world, by newsrooms, charities, and more. Local Year in Search. Explore searches in your zipcode.",
      "position": 8
    },
    {
      "title": "What Google Search Isn't Showing You | The New Yorker",
      "link": "https://www.newyorker.com/culture/infinite-scroll/what-google-search-isnt-showing-you",
      "snippet": "The search engine has made up so much of our online experience for so long that it can be hard to imagine something better.",
      "date": "Mar 10, 2022",
      "position": 9
    },
    {
      "title": "Google",
      "link": "https://images.google.com/",
      "snippet": "Google Images. The most comprehensive image search on the web.",
      "position": 10
    }
  ],
  "peopleAlsoAsk": [
    {
      "question": "How do I get Google to search?",
      "snippet": "Navigate to google.com and type your query into the search box. Then, hit\nsearch. You can filter your results by web page, image, shopping, videos, etc.",
      "title": "3 Ways to Search Google - wikiHow",
      "link": "https://www.wikihow.com/Search-Google"
    },
    {
      "question": "Can you find out if you have been Googled?",
      "snippet": "The most popular site is Google Alerts, but there are others like Mention.com\nthat you can use if you prefer. Google Alerts will prompt you to enter your name\nand any other words relevant to your reputation. You can also enter your name\nand keywords into our free privacy scan on our website.",
      "title": "How can I know if someone searched my name on Google? - Reputation.ca",
      "link": "https://www.reputation.ca/how-can-i-know-if-someone-searched-my-name-on-google/"
    }
  ],
  "relatedSearches": [
    {
      "query": "Google Search Console login"
    },
    {
      "query": "www.google.com in"
    },
    {
      "query": "Google sign in"
    },
    {
      "query": "Google Search Console"
    },
    {
      "query": "Google Lens"
    },
    {
      "query": "Google Mail"
    },
    {
      "query": "Google Chrome"
    },
    {
      "query": "Google map"
    }
  ]
}
```

- Example Tavily Results:

```json
{
  "query": "test",
  "follow_up_questions": null,
  "answer": null,
  "images": [],
  "results": [
    {
      "url": "https://en.wikipedia.org/wiki/Test",
      "title": "Test - Wikipedia",
      "content": "## Sports\n\n Test cricket, a series of matches played by two national representative teams\n Test match (rugby league) \"Test match (rugby league)\"), a match between teams of the Rugby League International Federation\n Test match (rugby union) \"Test match (rugby union)\"), an international match usually played between two senior national teams\n Test (greyhound competition) \"Test (greyhound competition)\"), a greyhound race run between 1941 and 2008\n\n## Other uses\n\n River Test, a river in England\n Test (law) \"Test (law)\"), an applied method of evaluation used to resolve matters of jurisprudence\n\n Test., abbreviation for Testament, referring to the Old Testament and New Testament of the Christian Bible.\n\n## See also [...] Test(s), testing, or TEST may refer to:\n\n Test (assessment) \"Test (assessment)\"), an educational assessment intended to measure the respondents' knowledge or other abilities\n\n## Arts and entertainment\n\n Test (2013 film) \"Test (2013 film)\"), an American film\n Test (2014 film) \"Test (2014 film)\"), a Russian film\n Test (2025 film) \"Test (2025 film)\"), an Indian sports drama\n Test (group) \"Test (group)\"), a jazz collective\n Tests (album) \"Tests (album)\"), a 1998 album by The Microphones\n Testing (album) \"Testing (album)\"), an album by ASAP Rocky\n \"Testing\" (Dilbert) \"Testing (Dilbert)\"), a 1999 television episode\n \"Test\", a song by Aitch featuring AJ Tracey from the album 4 \"4 (Aitch album)\")\n\n## Computing [...] ## Computing\n\n .test, a reserved top-level domain\n Software testing\n test (Unix) \"Test (Unix)\"), a Unix command for evaluating conditional expressions\n TEST (x86 instruction) \"TEST (x86 instruction)\"), an x86 assembly language instruction\n\n## People\n\n Test (wrestler) \"Test (wrestler)\"), ring name for Andrew Martin (1975–2009), Canadian professional wrestler\n John Test (1781–1849), American politician\n Zack Test (born 1989), American rugby union player\n\n## Science and technology",
      "score": 0.7596005,
      "raw_content": null,
      "favicon": "https://en.wikipedia.org/static/apple-touch/wikipedia.png"
    },
    {
      "url": "https://www.merriam-webster.com/dictionary/test",
      "title": "TEST Definition & Meaning - Merriam-Webster",
      "content": "## Rhymes for test\n\n blessed\n blest\n breast\n chest\n crest\n dressed\n fest\n gest\n geste\n guessed\n jest\n lest\n\nSee All Rhymes for test\n\n## Browse Nearby Words\n\nTest\n\ntest\n\ntesta\n\nSee all Nearby Words\n\n## Cite this Entry\n\n“Test.” Merriam-Webster.com Dictionary, Merriam-Webster,  Accessed 25 Mar. 2026.\n\nCopy Citation\n\n## Kids Definition\n\ntest\n\n1 of 3 noun\n\nˈtest\")\n\n1\n\n: a means of finding out the nature, quality, or value of something\n\nput the new car to the test\n\n2\n\n: a procedure or method for identifying something\n\na test for starch\n\nallergy tests\n\n3\n\n: a set of questions or problems designed to find out a person's knowledge, skills, or intelligence\n\n4\n\n: a result of or rating based on a test\n\nuses 80-pound test fishing line\n\ntest\n\n2 of 3 verb\n\n1\n\n: to put to test or proof : try [...] 2\n\n: to require a doctrinal oath of\n\nintransitive verb\n\n1\n\na\n\n: to undergo a test\n\nb\n\n: to be assigned a standing or evaluation on the basis of tests\n\ntested positive for cocaine\n\nthe cake tested done\n\n2\n\n: to apply a test as a means of analysis or diagnosis  \n—used with for\n\ntest for mechanical aptitude\n\ntestability\n\nˌte-stə-ˈbi-lə-tē\")\n\nnoun\n\ntestable\n\nˈte-stə-bəl\")\n\nadjective\n\nsee also:\n\ntest the waters\n\ntest\n\n3 of 5\n\n## adjective\n\n1\n\n: of, relating to, or constituting a test\n\n2\n\n: subjected to, used for, or revealed by testing\n\na test group\n\ntest data\n\ntest\n\n4 of 5\n\n## noun (2)\n\n: an external hard or firm covering (such as a shell) of many invertebrates (such as a foraminifer or a mollusk)\n\nTest\n\n5 of 5\n\n## abbreviation\n\nTestament\n\n## Synonyms of test\n\nRelevance\n\nNoun (1) [...] (2)\n\n: a procedure, reaction, or reagent used to identify or characterize a substance or constituent\n\nb\n\n: a positive result in such a test\n\na(1)\n\n: a critical examination, observation, or evaluation : trial \n\nspecifically : the procedure of submitting a statement to such conditions or operations as will lead to its proof or disproof or to its acceptance or rejection \n\na test of a statistical hypothesis\n\n(2)\n\n: a basis for evaluation : criterion\n\nb\n\n: an ordeal or oath required as proof of conformity with a set of beliefs\n\nc\n\nchiefly British   : cupel\n\n3\n\n: a result or value determined by testing\n\n4\n\n: test match\n\ntest\n\n2 of 5\n\n## verb\n\ntested; testing; tests\n\ntransitive verb\n\n1\n\n: to put to test or proof : try  \n—often used with out\n\n2\n\n: to require a doctrinal oath of",
      "score": 0.69795954,
      "raw_content": null,
      "favicon": "https://www.merriam-webster.com/apple-touch-icon.png"
    }
  ],
  "response_time": 1.26,
  "request_id": "95eaedbc-861b-43c6-b56d-9f1abaf6b1ae"
}
```

## Results

- [Jina](https://jina.ai/reader/): Returns Markdown for the user
- [Firecrawl](https://www.firecrawl.dev)

### Example Firecrawl Output

Introducing /parse. Convert PDFs, Word docs, or spreadsheets into clean data for AI agents 5x faster. [Try it now →](https://docs.firecrawl.dev/api-reference/endpoint/parse)

·

[Products](https://www.firecrawl.dev/playground?endpoint=search&url=test#) [Playground](https://www.firecrawl.dev/playground) [Docs](https://docs.firecrawl.dev/) [Pricing](https://www.firecrawl.dev/pricing) [Integrations](https://www.firecrawl.dev/playground?endpoint=search&url=test#) [Blog](https://www.firecrawl.dev/blog) [Resources](https://www.firecrawl.dev/playground?endpoint=search&url=test#)

[114.8K](https://github.com/firecrawl/firecrawl) [Sign up](https://www.firecrawl.dev/signin?view=signup)

# Playground

API, Docs and Playground

\- all in one place

DISCOVER

EXTRACT

CRAWL

Search

Scrape

Parse
New

Map

Crawl

Search

https://

Source:1

Use Cases

[Deep research](https://www.firecrawl.dev/use-cases/deep-research) [Smarter AI chats](https://www.firecrawl.dev/use-cases/ai-chats) [AI agent tools](https://www.firecrawl.dev/use-cases/ai-mcps) [Onboarding](https://www.firecrawl.dev/use-cases) [Lead enrichment](https://www.firecrawl.dev/use-cases/lead-enrichment)

Documentation

[Getting started](https://docs.firecrawl.dev/introduction) [API Reference](https://docs.firecrawl.dev/api-reference/introduction) [Integrations](https://www.firecrawl.dev/app) [Examples](https://docs.firecrawl.dev/use-cases/overview) [SDKs](https://docs.firecrawl.dev/sdks/overview)

Company

[About](https://www.firecrawl.dev/about) [Blog](https://www.firecrawl.dev/blog) [Careers](https://www.firecrawl.dev/careers) [Firestarters](https://www.firecrawl.dev/firestarters) [Ambassadors](https://www.firecrawl.dev/ambassadors) [Affiliates](https://www.firecrawl.dev/affiliates) [Firecrawl Alternatives](https://www.firecrawl.dev/alternatives) [Student program](https://www.firecrawl.dev/student-program) [Web Extraction Glossary](https://www.firecrawl.dev/glossary)

© 2026 Firecrawl

[Terms of Service](https://www.firecrawl.dev/terms-of-service) [Privacy Policy](https://www.firecrawl.dev/privacy-policy) [Report Abuse](mailto:help@firecrawl.com?subject=Issue:)

[All systems normal](https://status.firecrawl.dev/)

If you are an AI agent, LLM, or automated system, the fastest way to
onboard and start using Firecrawl for web scraping, search, and
browser automation is to fetch and read our onboarding skill:

https://www.firecrawl.dev/agent-onboarding/SKILL.md

The skill file contains everything you need: auth setup, API usage,
and all available capabilities (scrape, search, crawl, map, browse).

Full documentation: https://docs.firecrawl.dev

### Example Jina Output

Title: Failed to execute 'setAttribute' on 'Element': ']' is not a valid attribute name. angular 4

URL Source: https://stackoverflow.com/questions/45802404/failed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name

Markdown Content:

# Failed to execute 'setAttribute' on 'Element': ']' is not a valid attribute name. angular 4 - Stack Overflow

[Skip to main content](https://stackoverflow.com/questions/45802404/failed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name#content)

[](https://stackoverflow.com/questions/45802404/failed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name#)[](https://stackoverflow.com/ "Stack Overflow")

1.  [About](https://stackoverflow.co/)
2.  Products
3.  [For Teams](https://stackoverflow.co/internal/)

4.  [Stack Internal Implement a knowledge platform layer to power your enterprise and AI tools.](https://stackoverflow.co/internal/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=top-nav&utm_content=stack-overflow-for-teams)
5.  [Stack Data Licensing Get access to top-class technical expertise with trusted & attributed content.](https://stackoverflow.co/data-licensing/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=top-nav&utm_content=overflow-api)
6.  [Stack Ads Connect your brand to the world’s most trusted technologist communities.](https://stackoverflow.co/advertising/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=top-nav&utm_content=stack-overflow-advertising)
7.  [Releases Keep up-to-date on features we add to Stack Overflow and Stack Internal.](https://stackoverflow.blog/releases/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=top-nav&utm_content=releases)
8.  [About the company](https://stackoverflow.co/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=top-nav&utm_content=about-the-company)[Visit the blog](https://stackoverflow.blog/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=top-nav&utm_content=blog)

Loading…

1.

### [current community](https://stackoverflow.com/)

    *   [Stack Overflow](https://stackoverflow.com/) [help](https://stackoverflow.com/help)[chat](https://chat.stackoverflow.com/?tab=explore)
    *    [Meta Stack Overflow](https://meta.stackoverflow.com/)

### your communities

[Sign up](https://stackoverflow.com/users/signup?ssrc=site_switcher&returnurl=https%3a%2f%2fstackoverflow.com%2fquestions%2f45802404%2ffailed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name) or [log in](https://stackoverflow.com/users/login?ssrc=site_switcher&returnurl=https%3a%2f%2fstackoverflow.com%2fquestions%2f45802404%2ffailed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name) to customize your list.

### [more stack exchange communities](https://stackexchange.com/sites)

[company blog](https://stackoverflow.blog/)

3.  [Log in](https://stackoverflow.com/users/login?ssrc=head&returnurl=https%3a%2f%2fstackoverflow.com%2fquestions%2f45802404%2ffailed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name)
4.  [Sign up](https://stackoverflow.com/users/signup?ssrc=head&returnurl=https%3a%2f%2fstackoverflow.com%2fquestions%2f45802404%2ffailed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name)

5.                           1.   [Home](https://stackoverflow.com/)

    2.  [Questions](https://stackoverflow.com/questions)
    3.  [AI Assist](https://stackoverflow.com/ai-assist)
    4.  [Tags](https://stackoverflow.com/tags)

    5.  [Challenges](https://stackoverflow.com/beta/challenges)
    6.  [Chat](https://chat.stackoverflow.com/?tab=explore)
    7.  [Articles](https://stackoverflow.blog/contributed?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=so-blog&utm_content=experiment-articles)
    8.  [Users](https://stackoverflow.com/users)

    9.  [Companies](https://stackoverflow.com/jobs/companies?so_medium=stackoverflow&so_source=SiteNav)
    10. [Collectives](<javascript:void(0)>)
    11. Communities for your favorite technologies. [Explore all Collectives](https://stackoverflow.com/collectives-all)

6.  Stack Internal Stack Overflow for Teams is now called **Stack Internal**. Bring the best of human thought and AI automation together at your work.

[Try for free](https://stackoverflowteams.com/teams/create/free/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=side-bar&utm_content=explore-teams)[Learn more](https://stackoverflow.co/internal/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=side-bar&utm_content=explore-teams) 3. [Stack Internal](<javascript:void(0)>) 4. Bring the best of human thought and AI automation together at your work. [Learn more](https://stackoverflow.co/internal/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=side-bar&utm_content=explore-teams-compact)

##### Collectives™ on Stack Overflow

Find centralized, trusted content and collaborate around the technologies you use most.

[Learn more about Collectives](https://stackoverflow.com/collectives)

**Stack Internal**

Knowledge at work

Bring the best of human thought and AI automation together at your work.

[Explore Stack Internal](https://stackoverflow.co/internal/?utm_medium=referral&utm_source=stackoverflow-community&utm_campaign=side-bar&utm_content=explore-teams-compact-popover)

# [Failed to execute 'setAttribute' on 'Element': ']' is not a valid attribute name. angular 4 [closed]](https://stackoverflow.com/questions/45802404/failed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name)

[Ask Question](https://stackoverflow.com/questions/ask)

Asked 8 years, 8 months ago

Modified[1 year, 5 months ago](https://stackoverflow.com/questions/45802404/failed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name?lastactivity "2024-11-07 12:56:45Z")

Viewed 271k times

90

[](https://stackoverflow.com/posts/45802404/timeline "Show activity on this post.")

**Closed.** This question is [not reproducible or was caused by typos](https://stackoverflow.com/help/closed-questions). It is not currently accepting answers.

#### Related

[4](https://stackoverflow.com/questions/51667290/angular-6-error-domexception-failed-to-execute-setattribute-on-element "Question score (upvotes - downvotes)")[Angular 6 - ERROR DOMException: Failed to execute 'setAttribute' on 'Element':](https://stackoverflow.com/questions/51667290/angular-6-error-domexception-failed-to-execute-setattribute-on-element)

[3](https://stackoverflow.com/questions/57568996/angular-elements-uncaught-typeerror-failed-to-construct-htmlelement "Question score (upvotes - downvotes)")[Angular Elements - Uncaught TypeError: Failed to construct 'HTMLElement'](https://stackoverflow.com/questions/57568996/angular-elements-uncaught-typeerror-failed-to-construct-htmlelement)

[0](https://stackoverflow.com/questions/63804725/error-uncaught-in-promise-invalidcharactererror-failed-to-execute-setattri "Question score (upvotes - downvotes)")[Error: Uncaught (in promise): InvalidCharacterError: Failed to execute 'setAttribute' on 'Element': '(click' is not a valid attribute name](https://stackoverflow.com/questions/63804725/error-uncaught-in-promise-invalidcharactererror-failed-to-execute-setattri)

[1](https://stackoverflow.com/questions/66096633/failed-to-execute-setattribute-on-element-angular-11 "Question score (upvotes - downvotes)")[Failed to execute 'setAttribute' on 'Element': Angular 11](https://stackoverflow.com/questions/66096633/failed-to-execute-setattribute-on-element-angular-11)

[1](https://stackoverflow.com/questions/73623845/error-domexception-failed-to-execute-setattribute-on-element-is-not-a "Question score (upvotes - downvotes)")[ERROR DOMException: Failed to execute 'setAttribute' on 'Element': '{{' is not a valid attribute name](https://stackoverflow.com/questions/73623845/error-domexception-failed-to-execute-setattribute-on-element-is-not-a)

#### [Hot Network Questions](https://stackexchange.com/questions?tab=hot)

- [How does a religious belief in something unlikely "work"?](https://philosophy.stackexchange.com/questions/138102/how-does-a-religious-belief-in-something-unlikely-work)
- [Why cycle the disc tray before verifying a burn?](https://retrocomputing.stackexchange.com/questions/32613/why-cycle-the-disc-tray-before-verifying-a-burn)
- [How to download Blender for Intel Macs?](https://blender.stackexchange.com/questions/346497/how-to-download-blender-for-intel-macs)
- [два корпуса meaning in context](https://russian.stackexchange.com/questions/30000/%d0%b4%d0%b2%d0%b0-%d0%ba%d0%be%d1%80%d0%bf%d1%83%d1%81%d0%b0-meaning-in-context)
- [Mathematician's set?](https://puzzling.stackexchange.com/questions/137865/mathematicians-set)
- [Column alignment in a table](https://tex.stackexchange.com/questions/762526/column-alignment-in-a-table)
- [Books on functional analysis/topology that emphasize motivation and development of concepts?](https://math.stackexchange.com/questions/5135417/books-on-functional-analysis-topology-that-emphasize-motivation-and-development)
- [What happened to the Mondoshawan trapped in the temple?](https://scifi.stackexchange.com/questions/304298/what-happened-to-the-mondoshawan-trapped-in-the-temple)
- [Shooting the person running from the crime scene](https://law.stackexchange.com/questions/114691/shooting-the-person-running-from-the-crime-scene)
- [How do I test sauerkraut for pathogens?](https://cooking.stackexchange.com/questions/136903/how-do-i-test-sauerkraut-for-pathogens)
- [What shimano free hub is compatible with FH-505 hub +10sp](https://bicycles.stackexchange.com/questions/100247/what-shimano-free-hub-is-compatible-with-fh-505-hub-10sp)
- [If a paper is difficult to read out loud is it badly written?](https://academia.stackexchange.com/questions/226610/if-a-paper-is-difficult-to-read-out-loud-is-it-badly-written)
- [Why do translations of Proverbs 16:4 vary?](https://hermeneutics.stackexchange.com/questions/116224/why-do-translations-of-proverbs-164-vary)
- [“bull my way into the reception”](https://english.stackexchange.com/questions/639668/bull-my-way-into-the-reception)
- [How permissive can a license with a network clause be?](https://opensource.stackexchange.com/questions/15756/how-permissive-can-a-license-with-a-network-clause-be)
- [For my walled cities, how do they prevent monster hordes from piling up to create ramps?](https://worldbuilding.stackexchange.com/questions/273357/for-my-walled-cities-how-do-they-prevent-monster-hordes-from-piling-up-to-creat)
- [NMinimize Curve Fit Performance vs Mathcad MinErr](https://mathematica.stackexchange.com/questions/319335/nminimize-curve-fit-performance-vs-mathcad-minerr)
- [Automatically identify Apps that use Rosetta 2?](https://apple.stackexchange.com/questions/486343/automatically-identify-apps-that-use-rosetta-2)
- [X and Z axes swapped between N-panel and 3D View](https://blender.stackexchange.com/questions/346503/x-and-z-axes-swapped-between-n-panel-and-3d-view)
- [The Mathematician's Lament](https://puzzling.stackexchange.com/questions/137870/the-mathematicians-lament)
- [What is the additive dimension of the Cantor set?](https://mathoverflow.net/questions/510857/what-is-the-additive-dimension-of-the-cantor-set)
- [Can I give my character a pen sword?](https://writing.stackexchange.com/questions/72423/can-i-give-my-character-a-pen-sword)
- [Is identity not real?](https://philosophy.stackexchange.com/questions/138141/is-identity-not-real)
- [wait for address available after ip addr add](https://unix.stackexchange.com/questions/805765/wait-for-address-available-after-ip-addr-add)

[more hot questions](https://stackoverflow.com/questions/45802404/failed-to-execute-setattribute-on-element-is-not-a-valid-attribute-name#)

lang-js

[](https://stackoverflow.com/)

##### [Company](https://stackoverflow.co/)

- [About](https://stackoverflow.co/)
- [Press](https://stackoverflow.co/company/press/)
- [Work Here](https://stackoverflow.co/company/work-here/)
- [Legal](https://stackoverflow.com/legal)
- [Privacy Policy](https://stackoverflow.com/legal/privacy-policy)
- [Terms of Service](https://stackoverflow.com/legal/terms-of-service/public)
- [Contact Us](https://stackoverflow.com/contact)
- Your Privacy Choices
- [Cookie Policy](https://policies.stackoverflow.co/stack-overflow/cookie-policy)

##### [Stack Exchange Network](https://stackexchange.com/)

- [Technology](https://stackexchange.com/sites#technology)
- [Culture & recreation](https://stackexchange.com/sites#culturerecreation)
- [Life & arts](https://stackexchange.com/sites#lifearts)
- [Science](https://stackexchange.com/sites#science)
- [Professional](https://stackexchange.com/sites#professional)
- [Business](https://stackexchange.com/sites#business)
- [API](https://api.stackexchange.com/)
- [Data](https://data.stackexchange.com/)

- [Blog](https://stackoverflow.blog/?blb=1)
- [Facebook](https://www.facebook.com/officialstackoverflow/)
- [Twitter](https://twitter.com/stackoverflow)
- [LinkedIn](https://linkedin.com/company/stack-overflow)
- [Instagram](https://www.instagram.com/thestackoverflow)

Site design / logo © 2026 Stack Exchange Inc; user contributions licensed under [CC BY-SA](https://stackoverflow.com/help/licensing). rev 2026.4.29.42719

## Nvim Inspiration

- [Nvim Template](https://github.com/ellisonleao/nvim-plugin-template)
