export function LongText({ text }: { text: string }) {
  return (
    <span className="block max-w-xs truncate" title={text}>
      {text || "-"}
    </span>
  );
}
