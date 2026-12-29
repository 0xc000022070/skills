# Stores

Contents: How to use this, Accounts, Privacy, Payments, User and AI content,
Ratings, Being complete, Listing, Release gates.

## How to use this

Read from the official pages on 2026-12-29. Stores change their rules several
times a year. Before a release, open the linked page for each rule that
applies, and trust it over this file. Look at dates and numbers first. Quote
the rule when reporting a likely rejection.

[Apple](https://developer.apple.com/app-store/review/guidelines/) numbers its
guidelines, given here in brackets.
[Google](https://play.google.com/about/developer-content-policy/) splits its
policies by topic.

## Accounts

- An app that creates accounts lets people delete them inside the app, easy to
  find in account settings. Deactivating is not enough, and neither is "write
  to support" outside regulated industries (5.1.1(v)).
  [Apple](https://developer.apple.com/support/offering-account-deletion-in-your-app)
- Google also wants a web page where deletion can be requested without
  reinstalling the app.
  [Google](https://support.google.com/googleplay/android-developer/answer/13327111)
- Say what is deleted, what must be kept, how long it takes, and that a store
  subscription is cancelled separately.
- What works without an account is usable without one (5.1.1(v)).
- Offering Google, Facebook or similar sign-in on iOS means also offering one
  that shares only name and email, can hide the email and does not track for
  ads (4.8). There are exceptions; read them.

## Privacy

- The privacy policy is linked in the listing and inside the app. For Google
  it is a public web page, not a PDF.
- Permission texts say clearly what the data is for. The app cannot require
  tracking, location or notifications to unlock something else (5.1.2(i)).
- Tracking across other companies' apps needs Apple's tracking prompt. No
  reward for accepting it.
- Sending personal data to a third party, **including an AI service**, is
  disclosed and accepted first (5.1.2(i)).
- On Google, collecting data people would not expect needs a disclosure in the
  app itself, right before the consent, with an active yes. Leaving the screen
  is not a yes.
  [Google](https://support.google.com/googleplay/android-developer/answer/9888076)
- The privacy labels and the data safety form match what the app and its SDKs
  really send.

## Payments

Which payment system is allowed depends on what is sold and in which country,
and it changes often. Check it before designing a paywall.

- The paywall shows the plan's name, its length, what it includes and the full
  price charged, which is the largest price on the screen. "Only 4 a month" on
  a yearly plan is smaller.
  [Apple](https://developer.apple.com/app-store/subscriptions/),
  [Google](https://support.google.com/googleplay/android-developer/answer/9900533)
- A trial says how long it lasts, what is charged after it and how to cancel.
- There is a visible way to close it, to restore purchases (3.1.1), and to
  read the terms and the privacy policy.
- Managing or cancelling is easy to reach from account settings.

## User and AI content

- Apps where people post include filtering, reporting, blocking and a visible
  contact (1.2). Google also wants the terms accepted before posting.
  [Google](https://support.google.com/googleplay/android-developer/answer/9876937)
- Apps that generate content with AI let people report a result without
  leaving the app.
  [Google](https://support.google.com/googleplay/android-developer/answer/13985936)

## Ratings

- Use the system prompt, after the person got something done, never at launch
  or in the middle of a task. Read
  [5.6.1](https://developer.apple.com/app-store/review/guidelines/#5.6.1) first.
- No question before it ("Do you like the app?"), no reward, and nothing
  locked behind it (3.2.2(x)).
- A "Rate us" button opens the store page. The system prompt may silently not
  appear, so a button must not depend on it.
  [Google](https://developer.android.com/guide/playcore/in-app-review)

## Being complete

- No placeholder text, dead buttons, empty sections, test data or "coming
  soon" (2.1).
- The app does more than wrap a website (4.2).
- The iOS app and its listing do not mention other mobile platforms (2.3.10).
  Search the shared strings for "Android" and "Google Play".
- Reviewers get a working account, its data and any one-time code, with the
  server on.

## Listing

| | App Store | Google Play |
| --- | --- | --- |
| Name | 30 characters | 30 characters, no emoji, no "#1", price or "new" |
| Screenshots | 1 to 10 per device size; iPad ones if it runs on iPad | 2 to 8 for phones; 4 or more at 1080px to be featured |
| Icon | from the app build | 512px square PNG, no rounded corners or shadow added |
| Other | no transparency in screenshots | feature graphic 1024 by 500 |

- Screenshots show the real app in use, not only a title, login or splash
  (2.3.3), and match the current version.
- The first two carry the message; most people see no more. Captions stay
  readable at thumbnail size, in each language listed.
- Sizes:
  [Apple](https://developer.apple.com/help/app-store-connect/reference/screenshot-specifications/),
  [Google](https://support.google.com/googleplay/android-developer/answer/9866151)
- Apple's accessibility labels are optional today. Claim one only if every
  common task works with it.
  [Apple](https://developer.apple.com/help/app-store-connect/manage-app-accessibility/overview-of-accessibility-nutrition-labels)

## Release gates

- Google: new apps and updates target API 36 since 2026-08-31.
  [Target API](https://support.google.com/googleplay/android-developer/answer/11926878)
- Google: a new personal account needs 12 testers opted in for 14 days in a
  row before production. Plan for it.
  [Testing](https://support.google.com/googleplay/android-developer/answer/14151465)
- Apple: built with Xcode 26 and its SDKs since 2026-04-28, and the newer age
  rating questions answered.
  [Upcoming requirements](https://developer.apple.com/news/upcoming-requirements/)
