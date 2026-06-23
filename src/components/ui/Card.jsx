export default function Card({ className = '', children, ...props }) {
  return (
    <div className={`glass animar-entrada rounded-2xl ${className}`} {...props}>
      {children}
    </div>
  )
}
