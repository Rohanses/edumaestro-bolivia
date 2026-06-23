export default function Input({ label, helper, error, className = '', id, ...props }) {
  const inputId = id || props.name
  return (
    <div className={className}>
      {label && (
        <label htmlFor={inputId} className="block text-sm font-medium text-slate-700 mb-1.5">
          {label}
        </label>
      )}
      <input
        id={inputId}
        className={`w-full rounded-xl border bg-card/70 px-3.5 py-2.5 text-sm text-slate-800
          placeholder:text-slate-400 transition-[box-shadow,border-color] duration-200
          focus:outline-none focus:ring-4 focus:ring-primary/20 focus:border-primary
          ${error ? 'border-danger' : 'border-border'}`}
        {...props}
      />
      {helper && !error && <p className="mt-1 text-xs text-slate-500">{helper}</p>}
      {error && <p className="mt-1 text-xs text-danger">{error}</p>}
    </div>
  )
}
