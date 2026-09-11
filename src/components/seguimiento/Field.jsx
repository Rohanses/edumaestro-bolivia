import { useId } from 'react'
export default function Field({ label, options, multiline, ...props }) {
  const id = useId()
  const style =
    'block w-full rounded-lg border border-primary/20 bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary/40'
  return (
    <div className="block space-y-1 text-sm font-medium">
      <label htmlFor={id}>{label}</label>
      {options ? (
        <select id={id} className={style} {...props}>
          {options.map((v) => (
            <option
              key={typeof v === 'string' ? v : v.value}
              value={typeof v === 'string' ? v : v.value}
            >
              {typeof v === 'string' ? v : v.label}
            </option>
          ))}
        </select>
      ) : multiline ? (
        <textarea id={id} className={style} rows={3} {...props} />
      ) : (
        <input id={id} className={style} {...props} />
      )}
    </div>
  )
}
