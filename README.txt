WAKEUP — FREE ANDROID-FRIENDLY SEARCH PWA
==========================================

WHAT THIS IS
- A static, mobile-friendly search website.
- The combined result panels query six public research/catalogue APIs:
  Wikipedia, OpenAlex, Crossref, Internet Archive, Open Library, and Europe PMC.
- Five web search provider shortcuts (DuckDuckGo, Brave, Mojeek, Bing, Google)
  open the provider's own results page in a new tab with your query.
- No paid API key is required. Supabase is used to record search history for CreatorAdmin.
- The service worker caches the app shell so the interface can reopen offline.
  Live search requires an internet connection.

IMPORTANT LIMITATIONS
- This is not a complete independent web index and cannot guarantee all web results.
- Public APIs can rate-limit, change, or be temporarily unavailable.
- Search provider shortcuts are not merged into the combined results. They open
  each provider's own page; scraping their pages from a browser would be unreliable
  and often blocked by browser security (CORS).
- GitHub Pages is free within its published limits. A custom domain is optional
  and usually costs money. Free hosting is not an uptime or unlimited-traffic promise.
- Search terms are sent to the selected external providers. Do not search for
  passwords, private personal data, or other sensitive information.
- This does not access private databases, bypass paywalls, or defeat access controls.

PUBLISH FOR FREE WITH GITHUB PAGES
1. Create/sign in to a GitHub account: https://github.com/signup
2. Create a NEW PUBLIC repository named: wakeup-search
3. Upload these files to the repository root:
     index.html
     manifest.webmanifest
     sw.js
     icon.svg
     README.txt
4. Open repository Settings -> Pages.
5. Under Build and deployment, choose "Deploy from a branch".
6. Select branch "main" and folder "/ (root)", then Save.
7. Wait for GitHub Pages to publish. Your site address will look like:
     https://YOUR-GITHUB-USERNAME.github.io/wakeup-search/
8. Open that HTTPS address in Chrome on Android.
9. Chrome menu (three dots) -> "Install app" or "Add to Home screen".
10. Launch WakeUp from your home screen.

UPDATES
Edit index.html in the GitHub repository and commit changes. GitHub Pages
will publish the update. If the old app shell remains cached, close/reopen
the app or clear the site's storage in Chrome settings.

PRIVACY
WakeUp records search terms, timestamps, request IP address, and available
browser/device headers through its Supabase backend. CreatorAdmin can view and
export these records. External API providers also receive queries sent to them.
Do not enter passwords or sensitive personal information. Publish a retention
period and contact method before launch; the on-page notice is not a complete
privacy policy or legal review.

SOURCES / API DOCUMENTATION
- Wikipedia API: https://www.mediawiki.org/wiki/API:Search
- OpenAlex API: https://docs.openalex.org/
- Crossref API: https://www.crossref.org/documentation/retrieve-metadata/rest-api/
- Internet Archive API: https://archive.org/developers/
- Open Library API: https://openlibrary.org/developers/api
- Europe PMC API: https://europepmc.org/RestfulWebService
- GitHub Pages: https://docs.github.com/en/pages
