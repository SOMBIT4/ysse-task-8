import { Link } from "react-router-dom";
import Badge from "./Badge";
import { formatDate } from "../utils/formatDate";
import { noticeCategoryVariant } from "../data/navigation";

const readMoreClass =
  "-my-1.5 mt-auto inline-flex items-center gap-1.5 self-start rounded-full py-1.5 text-sm font-semibold text-brand-700 transition-colors hover:text-brand-900 focus-visible:outline-none focus-visible:ring-4 focus-visible:ring-brand-500/20";

// Pass `onReadMore` to open details in place, or `to` to link to another page.
function NoticeCard({ notice, onReadMore, to }) {
  const readMoreContent = (
    <>
      Read More
      <span aria-hidden="true" className="inline-block transition-transform group-hover:translate-x-1">
        &rarr;
      </span>
    </>
  );

  return (
    <article className="group flex h-full flex-col rounded-2xl border border-line bg-white p-6 shadow-card transition duration-300 hover:-translate-y-1 hover:border-brand-200 hover:shadow-card-hover">
      <div className="mb-4 flex flex-wrap items-center justify-between gap-2">
        <Badge variant={noticeCategoryVariant[notice.category] ?? "brand"}>{notice.category}</Badge>
        <time dateTime={notice.date} className="text-xs font-medium text-muted">
          {formatDate(notice.date)}
        </time>
      </div>
      <h3 className="mb-2 text-lg font-bold leading-snug text-brand-900">{notice.title}</h3>
      <p className="mb-6 text-sm leading-relaxed text-muted">{notice.description}</p>

      {to ? (
        <Link to={to} className={readMoreClass}>
          {readMoreContent}
        </Link>
      ) : (
        <button type="button" onClick={() => onReadMore?.(notice)} className={readMoreClass}>
          {readMoreContent}
        </button>
      )}
    </article>
  );
}

export default NoticeCard;
