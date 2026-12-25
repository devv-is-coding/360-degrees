# Travel agency app

The customer app of the travel-agency platform, one for each **Agency**: customers browse the agency's **Listings**, book and pay, follow their **Bookings**, chat with its staff and check in on their trips.

## The agency

**Agency**:
A travel business running on the platform, with its own domain, customers and catalog. Each has its own app and **Landing page**; the first is 360 Degrees Travel & Tours, in Dumaguete.
_Avoid_: Tenant, branch, company

**Plan feature**:
A capability the **Agency**'s plan includes, such as bookings or chat. A screen whose plan feature is missing is hidden.
_Avoid_: Permission, module, add-on

**Read-only agency**:
An **Agency** that is paused, suspended or closed: its customers can still read everything, but can change nothing.
_Avoid_: Disabled agency, maintenance mode

**App config**:
What the **Agency** tells its app at every launch: its branding, support contacts, currency, status and **Plan features**.
_Avoid_: Settings, tenant config

**Branding**:
The **Agency**'s display name, logo and two colours, which the app takes on at runtime.
_Avoid_: Theme, white label

**Agency folder**:
What the app and the **Landing page** know of an **Agency** before they reach the platform: its names, addresses, look and own words.
_Avoid_: Tenant config, flavor, theme file

## People and accounts

**Customer**:
A person with an account at the **Agency**, who uses this app. A customer belongs to exactly one agency at a time.
_Avoid_: User, client, guest (a guest is someone browsing without signing in)

**Guest**:
Someone using the app without signing in. A guest can browse the catalog and ask the **Assistant**, but not book, save, chat or see **Bookings**.
_Avoid_: Anonymous user, visitor

**Staff**:
The **Agency**'s people (Admin, Manager, Staff) who work in the web console. They never use this app.
_Avoid_: Agent (except in "talk to an agent"), admin

**Device**:
One place a **Customer** is signed in, named by them, such as "Pixel 8". They can see their devices and sign the others out.
_Avoid_: Session, token, login

**Transfer request**:
A **Customer** of another **Agency** asking to move to this one. The agency they are leaving decides it.
_Avoid_: Migration, account move

## Catalog

**Listing**:
Something the **Agency** sells: a **Tour**, a **Hotel stay** or a **Visa service**.
_Avoid_: Product, package, item

**Tour**:
A **Listing** with dated departures, seats and an **Itinerary**.
_Avoid_: Trip, excursion

**Hotel stay**:
A **Listing** of rooms booked by the night, between a check-in and a check-out date.
_Avoid_: Hotel, room, accommodation

**Visa service**:
A **Listing** where the **Agency** processes a visa application, with processing time and requirements.
_Avoid_: Visa, visa package

**Option**:
One bookable choice within a **Listing**, with its own price and **Availability**, such as "Solo" or "Deluxe room".
_Avoid_: Variant, package, rate

**Availability**:
What is left of an **Option**: seats, rooms per night, or unlimited.
_Avoid_: Stock, inventory (inventory is the plan feature's name), slots

**Itinerary**:
A **Tour**'s ordered stops, each a place with dates; some stops also have map coordinates.
_Avoid_: Route (the route is only the map line), schedule

**Booking question**:
A question a **Listing** asks on every **Booking line**, such as a passport number.
_Avoid_: Form field, custom field

## Bookings and money

**Booking**:
A **Customer**'s order of one or more **Booking lines**, identified by its reference. The **Agency** approves or rejects it.
_Avoid_: Order, reservation, purchase

**Booking line**:
One **Option** within a **Booking**, with its quantity or dates, guests and answers to the **Booking questions**.
_Avoid_: Item, line item

**Hold**:
The time a pending **Booking** keeps its seats or rooms before it expires unpaid and unapproved.
_Avoid_: Reservation window, timeout

**Balance**:
What is still owed on a **Booking**.
_Avoid_: Due, outstanding, remaining

**Payment**:
Money paid on a **Booking**, by cash, card, Stripe or bank transfer. It can be pending, succeeded, failed or refunded.
_Avoid_: Transaction, charge

**Payment link**:
A Stripe page where the **Customer** pays the **Balance** by card, outside the app.
_Avoid_: Checkout, invoice link

**Refund**:
Money the **Customer** asks back on a **Booking**. The **Agency** decides it, then pays it out.
_Avoid_: Reimbursement, chargeback

## After booking

**Review**:
A **Customer**'s rating and words about a **Listing** they booked, given once per **Booking**, once it is paid in full.
_Avoid_: Rating, feedback, comment

**Wishlist**:
The **Listings** a **Customer** has saved for later.
_Avoid_: Favourites, saved items, bookmarks

**Notification**:
A piece of news for the **Customer**, such as a **Booking** approved, shown in the app's feed. There are no push notifications.
_Avoid_: Alert, message, push

**Chat**:
A conversation between a **Customer** and one member of **Staff**, asked for by the customer and taken by staff.
_Avoid_: Ticket, support request, conversation

**Assistant**:
The app's AI helper, which answers only from the **Agency**'s published facts and offers a **Chat** with staff.
_Avoid_: Chatbot, bot, AI chat

**Check-in**:
Recording that a **Customer** arrived: at a **Tour** stop by scanning the code on the guide's device, or at a **Hotel stay** by showing the **Booking**'s code to **Staff**.
_Avoid_: Scan, attendance
