import { useRef, useState, type PointerEvent, type ReactNode } from 'react';

interface FlipCardProps {
  front: ReactNode;
  back: ReactNode;
  revealed: boolean;
  disabled: boolean;
  onFlip: (revealed: boolean) => void;
}

export function FlipCard({ front, back, revealed, disabled, onFlip }: FlipCardProps) {
  const [angle, setAngle] = useState(0);
  const [drag, setDrag] = useState<number | null>(null);
  const pointer = useRef<{ id: number; x: number; width: number } | null>(null);
  const moved = useRef(false);

  function flip(direction: number) {
    setAngle(a => a + direction * 180);
    onFlip(!revealed);
  }

  function start(event: PointerEvent<HTMLButtonElement>) {
    if (!event.isPrimary || event.button !== 0 || pointer.current || disabled) return;
    const target = event.currentTarget;
    target.setPointerCapture(event.pointerId);
    pointer.current = { id: event.pointerId, x: event.clientX, width: target.clientWidth };
    moved.current = false;
  }

  function move(event: PointerEvent<HTMLButtonElement>) {
    const start = pointer.current;
    if (!start || event.pointerId !== start.id) return;
    const dx = event.clientX - start.x;
    if (Math.abs(dx) < 6 && !moved.current) return;
    moved.current = true;
    setDrag(Math.max(-180, Math.min(180, dx / start.width * 360)));
  }

  function finish(event: PointerEvent<HTMLButtonElement>) {
    const start = pointer.current;
    if (!start || event.pointerId !== start.id) return;
    pointer.current = null;
    setDrag(null);
    const dx = event.clientX - start.x;
    if (event.type !== 'pointerup' || disabled) {
      moved.current = true;
      return;
    }
    if (Math.abs(dx) >= 6) moved.current = true;
    if (Math.abs(dx) >= start.width / 4) flip(Math.sign(dx));
  }

  return (
    <div className="notebook-flip relative select-none">
      <button type="button" disabled={disabled}
        className="absolute inset-0 w-full rounded-2xl cursor-grab active:cursor-grabbing focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-sky-500"
        style={{ touchAction: 'pan-y pinch-zoom' }}
        aria-label={revealed ? 'Lật về mặt trước' : 'Lật thẻ xem nghĩa'}
        onPointerDown={start} onPointerMove={move} onPointerUp={finish}
        onPointerCancel={finish} onLostPointerCapture={finish}
        onClick={event => {
          // Browsers also dispatch a click after a captured drag.
          if (!moved.current || event.detail === 0) flip(revealed ? -1 : 1);
        }}
      />
      <div className="notebook-turn" data-dragging={drag !== null}
        style={{ transform: `rotateY(${angle + (drag ?? 0)}deg)` }}>
        <div className="notebook-side bg-linear-to-b from-sky-50 to-white" inert={revealed}>
          {front}
        </div>
        <div className="notebook-side notebook-back bg-linear-to-b from-white to-sky-50" inert={!revealed}>
          {back}
        </div>
      </div>
    </div>
  );
}
