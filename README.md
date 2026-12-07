# Flash alerts with htmx

A small expense tracker showing server-rendered flash alerts with [Sinatra](https://sinatrarb.com/), [htmx](https://htmx.org/), [_hyperscript](https://hyperscript.org/) and [TailwindCSS](https://tailwindcss.com/).

The alerts:

* stack in the top-right corner of the page
* dismiss themselves after a few seconds, using CSS animations only
* can be closed with the mouse or the keyboard
* work on a full page load, alongside a partial response, as the only content of a response, and after a client-side redirect

## Requirements

* Ruby 3.3 or later

## Running it

```bash
bundle install
bundle exec rackup -p 4567
```

Then open http://localhost:4567.

The data lives in memory, so restarting the server resets it.

## Where to look

* `components/`: the alert and flash alert components, rendered from ERB templates
* `public/css/flash_alert.css`: the enter, exit and collapse animations
* `helpers/`: rendering the alerts alongside responses and passing them through client-side redirects
* `app.rb`: the routes triggering each kind of alert
