import { createContext, useContext, useRef, useState, type MouseEvent as ReactMouseEvent, type ReactNode } from 'react';
import meta from './tokens.meta.json';

type Meta = Record<string, { cssVar: string; light?: string; dark?: string }>;
const tokenMeta = meta as Meta;

type Selection = { label: string; tokens: string[] } | null;
const Ctx = createContext<{ on: boolean; setOn: (v: boolean) => void; show: (s: Selection) => void }>({
  on: false,
  setOn: () => {},
  show: () => {},
});

export const useInspector = () => useContext(Ctx);

export function InspectorProvider({ children, initialOn = false }: { children: ReactNode; initialOn?: boolean }) {
  const [on, setOn] = useState(initialOn);
  const [selection, show] = useState<Selection>(null);
  return (
    <Ctx.Provider value={{ on, setOn, show }}>
      <div data-inspect={on ? 'on' : undefined}>{children}</div>
      {selection && <TokenSheet {...selection} onClose={() => show(null)} />}
    </Ctx.Provider>
  );
}

/** Marks a component with the token names it is built from. Long-press it (or click) while the inspector is on. */
export function TokenTag({ label, tokens, children }: { label: string; tokens: string[]; children: ReactNode }) {
  const { on, show } = useInspector();
  const timer = useRef<number>(undefined);
  // Only the innermost tag under the pointer answers, so a chip inside a card shows the chip.
  const innermost = (e: { target: EventTarget; currentTarget: EventTarget }) =>
    (e.target as Element).closest('.token-tag') === e.currentTarget;
  const open = (e: ReactMouseEvent) => {
    if (!on || !innermost(e)) return;
    e.preventDefault();
    e.stopPropagation();
    show({ label, tokens });
  };
  return (
    <div
      className="token-tag"
      onPointerDown={(e) => {
        if (!on || !innermost(e)) return;
        timer.current = window.setTimeout(() => show({ label, tokens }), 450);
      }}
      onPointerUp={() => window.clearTimeout(timer.current)}
      onPointerLeave={() => window.clearTimeout(timer.current)}
      onClickCapture={open}
    >
      {children}
    </div>
  );
}

function TokenSheet({ label, tokens, onClose }: { label: string; tokens: string[]; onClose: () => void }) {
  const theme = (document.documentElement.dataset.theme ?? 'light') as 'light' | 'dark';
  const styles = getComputedStyle(document.documentElement);
  return (
    <div className="sheet-backdrop" onClick={onClose}>
      <div className="sheet" onClick={(e) => e.stopPropagation()} role="dialog" aria-label={`${label} tokens`}>
        <h2 className="title">{label}</h2>
        <p className="caption muted">
          {theme === 'dark' ? 'Dark' : 'Light'} mode · {tokens.length} tokens
        </p>
        <ul className="token-list">
          {tokens.map((name) => {
            const m = tokenMeta[name];
            const value = m ? styles.getPropertyValue(m.cssVar).trim() : '';
            const isColor = value.startsWith('#');
            return (
              <li key={name}>
                <span className="swatch" style={isColor ? { background: `var(${m.cssVar})` } : { visibility: 'hidden' }} />
                <span className="token-name">
                  <span className="label">{name}</span>
                  <span className="caption muted">{m?.[theme] ?? ''}</span>
                  <code className="caption muted">{m?.cssVar}</code>
                </span>
                <span className="caption muted token-value">{value}</span>
              </li>
            );
          })}
        </ul>
      </div>
    </div>
  );
}

export function InspectorToggle() {
  const { on, setOn } = useInspector();
  return (
    <button className={`inspector-toggle${on ? ' on' : ''}`} onClick={() => setOn(!on)}>
      <svg className="icon small" viewBox="0 0 24 24" aria-hidden="true">
        <path d="M9 6 4 12l5 6M15 6l5 6-5 6" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" />
      </svg>
      {on ? 'Tokens on' : 'Tokens'}
    </button>
  );
}
