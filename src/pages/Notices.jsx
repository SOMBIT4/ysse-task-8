import { useEffect } from "react";
import { useSearchParams } from "react-router-dom";
import { motion, AnimatePresence } from "framer-motion";
import PageHeader from "../components/PageHeader";
import Section from "../components/Section";
import NoticeCard from "../components/NoticeCard";
import { noticeCategoryVariant } from "../data/navigation";
import FilterBar from "../components/FilterBar";
import EmptyState from "../components/EmptyState";
import Badge from "../components/Badge";
import Button from "../components/Button";
import { notices } from "../data/notices";
import { formatDate } from "../utils/formatDate";
import { useSearchFilter } from "../hooks/useSearchFilter";
import headerImg from "../assets/images/header-notices.jpg";

function Notices() {
  const {
    categories,
    activeCategory,
    setActiveCategory,
    search,
    setSearch,
    filteredItems: filteredNotices,
    resetFilters,
  } = useSearchFilter(notices);
  const [searchParams, setSearchParams] = useSearchParams();

  // The open notice lives in the URL (?notice=3) so the Home page can link straight to it.
  const selectedId = Number(searchParams.get("notice"));
  const selectedNotice = notices.find((n) => n.id === selectedId) ?? null;

  const openNotice = (notice) => setSearchParams({ notice: String(notice.id) });
  const closeNotice = () => setSearchParams({}, { replace: true });

  // Close the modal with Escape and stop the page scrolling behind it.
  useEffect(() => {
    if (!selectedNotice) return undefined;
    const onKey = (e) => e.key === "Escape" && setSearchParams({}, { replace: true });
    window.addEventListener("keydown", onKey);
    document.body.style.overflow = "hidden";
    return () => {
      window.removeEventListener("keydown", onKey);
      document.body.style.overflow = "";
    };
  }, [selectedNotice, setSearchParams]);

  return (
    <>
      <PageHeader
        eyebrow="Notices"
        title="Announcements & Updates"
        description="Stay informed about YSSE's latest internships, events, workshops, and recruitment opportunities."
        image={headerImg}
        imageAlt="Students walking together on campus"
        reverse
      />

      <Section>
        <FilterBar
          categories={categories}
          activeCategory={activeCategory}
          onCategoryChange={setActiveCategory}
          search={search}
          onSearchChange={setSearch}
          searchLabel="Search notices"
          searchPlaceholder="Search notices by title or keyword..."
          resultCount={filteredNotices.length}
        />

        {filteredNotices.length > 0 ? (
          <motion.div layout className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3 lg:gap-8">
            <AnimatePresence mode="popLayout">
              {filteredNotices.map((notice) => (
                <motion.div
                  key={notice.id}
                  layout
                  initial={{ opacity: 0, y: 16 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0, scale: 0.96 }}
                  transition={{ duration: 0.3 }}
                >
                  <NoticeCard notice={notice} onReadMore={openNotice} />
                </motion.div>
              ))}
            </AnimatePresence>
          </motion.div>
        ) : (
          <EmptyState
            icon="📭"
            title="No notices found"
            message="There are no notices matching your search or selected category right now. Try a different keyword or category."
            action={
              <Button onClick={resetFilters} variant="outline" size="sm">
                Clear filters
              </Button>
            }
          />
        )}
      </Section>

      <AnimatePresence>
        {selectedNotice && (
          <motion.div
            className="fixed inset-0 z-[60] flex items-end justify-center bg-brand-950/50 p-0 backdrop-blur-sm sm:items-center sm:p-6"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            onClick={closeNotice}
          >
            <motion.div
              role="dialog"
              aria-modal="true"
              aria-labelledby="notice-dialog-title"
              className="relative max-h-[90vh] w-full overflow-y-auto rounded-t-3xl bg-white p-6 shadow-2xl sm:max-w-lg sm:rounded-3xl sm:p-8"
              initial={{ opacity: 0, y: 40 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: 40 }}
              transition={{ type: "spring", stiffness: 320, damping: 30 }}
              onClick={(e) => e.stopPropagation()}
            >
              <button
                type="button"
                onClick={closeNotice}
                aria-label="Close notice"
                className="absolute right-4 top-4 flex h-9 w-9 items-center justify-center rounded-full bg-brand-50 text-xl leading-none text-brand-800 transition hover:bg-brand-100 focus-visible:outline-none focus-visible:ring-4 focus-visible:ring-brand-500/25"
              >
                ×
              </button>
              <Badge variant={noticeCategoryVariant[selectedNotice.category] ?? "brand"}>
                {selectedNotice.category}
              </Badge>
              <h3 id="notice-dialog-title" className="mt-4 pr-8 text-xl font-extrabold leading-snug text-brand-900 sm:text-2xl">
                {selectedNotice.title}
              </h3>
              <time dateTime={selectedNotice.date} className="mt-2 block text-sm font-medium text-muted">
                Published {formatDate(selectedNotice.date, "long")}
              </time>
              <p className="mt-5 leading-relaxed text-ink/80">{selectedNotice.details}</p>
              <div className="mt-8 flex flex-col gap-3 sm:flex-row">
                <Button to="/contact" size="sm">
                  Ask a question
                </Button>
                <Button onClick={closeNotice} variant="ghost" size="sm">
                  Close
                </Button>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </>
  );
}

export default Notices;
