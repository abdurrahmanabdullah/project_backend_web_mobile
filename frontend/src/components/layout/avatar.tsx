export function Avatar({ src, name }: { src: string | null; name: string }) {
  if (!src) {
    return (
      <span
        aria-hidden
        className="flex size-8 items-center justify-center rounded-full bg-cyan-600 text-sm font-medium text-white uppercase"
      >
        {name.charAt(0)}
      </span>
    );
  }
  // Avatars can come from any host, which next/image does not allow.
  // eslint-disable-next-line @next/next/no-img-element
  return <img src={src} alt="" className="size-8 rounded-full object-cover" />;
}
