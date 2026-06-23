export default function Select({ label, helper, error, className = '', id, children, ...props }) {
  const selectId = id || props.name
  return (
    <div className={className}>
      {label && (
        <label htmlFor={selectId} className="block text-sm font-medium text-slate-700 mb-1.5">
          {label}
        </label>
      )}
      <div className="relative">
        <select
          id={selectId}
          className={`w-full appearance-none rounded-xl border bg-card/70 px-3.5 py-2.5 pr-10 text-sm text-slate-800
            transition-[box-shadow,border-color] duration-200 focus:outline-none focus:ring-4 focus:ring-primary/20 focus:border-primary
            ${error ? 'border-danger' : 'border-border'}`}
          {...props}
        >
          {children}
        </select>
        <svg
          className="pointer-events-none absolute right-3 top-1/2 -translate-y-1/2 h-4 w-4 text-slate-400"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path strokeLinecap="round" strokeLinejoin="round" d="m19.5 8.25-7.5 7.5-7.5-7.5" />
        </svg>
      </div>
      {helper && !error && <p className="mt-1 text-xs text-slate-500">{helper}</p>}
      {error && <p className="mt-1 text-xs text-danger">{error}</p>}
    </div>
  )
}
