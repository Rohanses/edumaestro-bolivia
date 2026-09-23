export default function Card({ className = '', children, ...props }) {
  return (
    <div className={`glass animar-entrada rounded-[20px] ${className}`} {...props}>
      {children}
    </div>
  )
}
