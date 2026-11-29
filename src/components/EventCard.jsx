import Badge from "./Badge";
import { dateParts } from "../utils/formatDate";

function EventCard({ event }) {
  const { day, month } = dateParts(event.date);

  return (
    <article className="flex h-full gap-5 rounded-2xl border border-line bg-white p-5 shadow-card transition duration-300 hover:border-brand-200 hover:shadow-card-hover sm:p-6">
      <time
        dateTime={event.date}
        className="flex h-20 w-16 shrink-0 flex-col items-center justify-center rounded-xl bg-brand-600 text-white"
      >
        <span className="text-2xl font-extrabold leading-none">{day}</span>
        <span className="mt-1 text-xs font-semibold uppercase tracking-wider text-brand-100">
          {month}
        </span>
      </time>

      <div className="min-w-0 flex-1">
        <Badge variant="neutral" className="mb-2">
          {event.type}
        </Badge>
        <h3 className="text-base font-bold leading-snug text-brand-900 sm:text-lg">{event.title}</h3>
        <p className="mt-2 text-sm leading-relaxed text-muted">{event.description}</p>
        <dl className="mt-4 flex flex-col gap-1 text-xs font-medium text-muted sm:flex-row sm:flex-wrap sm:gap-x-4">
          <div className="flex items-center gap-1.5">
            <dt className="sr-only">Time</dt>
            <span aria-hidden="true">🕒</span>
            <dd>{event.time}</dd>
          </div>
          <div className="flex items-center gap-1.5">
            <dt className="sr-only">Location</dt>
            <span aria-hidden="true">📍</span>
            <dd>{event.location}</dd>
          </div>
        </dl>
      </div>
    </article>
  );
}

export default EventCard;
