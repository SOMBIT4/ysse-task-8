// Formats an ISO date string ("2026-11-10") for display.
// timeZone: "UTC" keeps the calendar day stable regardless of the visitor's timezone.
export function formatDate(isoDate, month = "short") {
  return new Date(isoDate).toLocaleDateString("en-US", {
    year: "numeric",
    month,
    day: "numeric",
    timeZone: "UTC",
  });
}

// Returns { day: "12", month: "Dec" } for calendar-style date blocks.
export function dateParts(isoDate) {
  const date = new Date(isoDate);
  return {
    day: date.toLocaleDateString("en-US", { day: "2-digit", timeZone: "UTC" }),
    month: date.toLocaleDateString("en-US", { month: "short", timeZone: "UTC" }),
  };
}
