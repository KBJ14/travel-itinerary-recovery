# Travel Itinerary Recovery

## Background

A traveler has already planned an afternoon in Seoul. When heavy rain makes their outdoor stop impractical, they need to revise the rest of the day. They already have tickets for a 6:00 p.m. performance and want to arrive by 5:30 p.m.

Any alternative needs to be open when the traveler arrives and leave enough time to reach the theater. The traveler also wants to keep other planned stops where possible and see what would change before applying a new plan.

## Challenge

Build a mobile-friendly web service that helps travelers revise an existing itinerary when a disruption makes part of it impractical.

Given the traveler's current time and location, planned stops, fixed commitments, and a request in their own words, propose a feasible revision to the remaining itinerary. Use the [Korea Tourism Organization's TourAPI](https://www.data.go.kr/data/15101578/openapi.do) as a source of destination information.

Show what changes, what stays in place, and why the revision fits. Let the traveler review the proposal before applying it. If essential information such as opening hours or travel time is unavailable, flag what needs confirmation. If no feasible revision is available, explain which constraints prevent one.

## Evaluation

More than one revision can be valid. A successful proposal preserves fixed commitments, allows enough time to travel between stops, and respects the available opening hours. Keep unaffected stops where practical and explain any additional changes.

Handle cases where the obvious alternative is closed, one delay affects multiple stops, or the available information is insufficient to recommend a change confidently.