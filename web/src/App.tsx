import { useEffect, useState } from 'react';
import { Icon, type IconName } from './icons';
import { InspectorProvider, InspectorToggle, TokenTag, useInspector } from './inspector';

// Invented sample content for the demo. No real user data.
const memories = [
  { title: 'Standup with the app team', time: '10:30 AM', summary: 'Agreed to ship the dark mode build to beta on Thursday.' },
  { title: 'Lunch at the corner café', time: '1:15 PM', summary: 'Tried the pesarattu. Bring Sam next time.' },
  { title: 'Call with Dad', time: '7:40 PM', summary: 'He wants the Goa trip photos by Sunday.' },
];

type Tab = 'home' | 'ask' | 'settings';
const tabs: { id: Tab; label: string; icon: IconName }[] = [
  { id: 'home', label: 'Home', icon: 'home' },
  { id: 'ask', label: 'Ask Neo', icon: 'sparkle' },
  { id: 'settings', label: 'Settings', icon: 'tune' },
];

// ?theme=dark&tab=ask&inspect=1 opens a given state (used for screenshots and the demo).
const params = new URLSearchParams(location.search);

export function App() {
  const [dark, setDark] = useState(params.get('theme') === 'dark');
  const [tab, setTab] = useState<Tab>((params.get('tab') as Tab) || 'home');

  useEffect(() => {
    document.documentElement.dataset.theme = dark ? 'dark' : 'light';
  }, [dark]);

  return (
    <InspectorProvider initialOn={params.get('inspect') === '1'}>
      <div className="shell">
        <Nav tab={tab} onTab={setTab} />
        <main className="content">
          <div className="toggle-slot">
            <InspectorToggle />
          </div>
          <div className="screen">
            {tab === 'home' && <Home onAsk={() => setTab('ask')} />}
            {tab === 'ask' && <AskNeo />}
            {tab === 'settings' && <Settings dark={dark} onDark={setDark} />}
          </div>
        </main>
      </div>
    </InspectorProvider>
  );
}

function Nav({ tab, onTab }: { tab: Tab; onTab: (t: Tab) => void }) {
  return (
    <TokenTag label="Navigation" tokens={['surface.raised', 'border.subtle', 'brand.primary', 'text.secondary', 'nav.width']}>
      <nav className="nav">
        <div className="logo display">neo</div>
        {tabs.map((t) => (
          <button key={t.id} className={`nav-item${t.id === tab ? ' selected' : ''}`} onClick={() => onTab(t.id)}>
            <span className="nav-pill">
              <Icon name={t.icon} />
            </span>
            <span className="caption">{t.label}</span>
          </button>
        ))}
      </nav>
    </TokenTag>
  );
}

function Home({ onAsk }: { onAsk: () => void }) {
  return (
    <>
      <p className="caption muted">Saturday, 19 December</p>
      <h1 className="display">Good evening, Ria</h1>
      <h2 className="title section">Today's memories</h2>
      <div className="stack">
        {memories.map((m) => (
          <MemoryCard key={m.title} {...m} />
        ))}
      </div>
      <div className="center">
        <PrimaryButton icon="sparkle" label="Ask Neo about today" onClick={onAsk} />
      </div>
    </>
  );
}

function MemoryCard({ title, time, summary }: { title: string; time: string; summary: string }) {
  return (
    <TokenTag
      label="Memory card"
      tokens={['card.bg', 'card.border', 'card.radius', 'card.padding', 'shadow.raised', 'typography.label', 'text.primary', 'text.secondary']}
    >
      <article className="card">
        <div className="row">
          <span className="label grow">{title}</span>
          <span className="caption muted">{time}</span>
        </div>
        <p className="body muted">{summary}</p>
      </article>
    </TokenTag>
  );
}

function PrimaryButton({ label, icon, onClick }: { label: string; icon?: IconName; onClick: () => void }) {
  return (
    <TokenTag label="Primary button" tokens={['button.primary.bg', 'button.primary.text', 'radius.full', 'typography.label', 'space.4']}>
      <button className="button-primary" onClick={onClick}>
        {icon && <Icon name={icon} />}
        <span className="label">{label}</span>
      </button>
    </TokenTag>
  );
}

function AskNeo() {
  return (
    <div className="ask">
      <h1 className="display">Ask Neo</h1>
      <div className="chat">
        <Bubble mine text="What did I promise Dad today?" />
        <Bubble text="You said you would send him the Goa trip photos by Sunday." />
        <Bubble mine text="Can you make an album of them?" />
        <TokenTag label="Agent status chip" tokens={['chip.bg', 'chip.text', 'state.agent.working', 'radius.full', 'typography.caption']}>
          <span className="chip caption">
            <span className="dot" />
            Neo is gathering your Goa photos…
          </span>
        </TokenTag>
      </div>
      <TokenTag label="Input pill" tokens={['surface.raised', 'border.subtle', 'radius.full', 'text.secondary', 'button.primary.bg']}>
        <form className="input-pill" onSubmit={(e) => e.preventDefault()}>
          <input className="body" placeholder="Ask about your day" aria-label="Ask about your day" />
          <button className="send" aria-label="Send">
            <Icon name="up" />
          </button>
        </form>
      </TokenTag>
    </div>
  );
}

function Bubble({ text, mine = false }: { text: string; mine?: boolean }) {
  const tokens = mine
    ? ['brand.primary', 'text.onBrand', 'radius.4', 'typography.body']
    : ['card.bg', 'card.border', 'text.primary', 'radius.4', 'typography.body'];
  return (
    <div className={`bubble-row${mine ? ' mine' : ''}`}>
      <TokenTag label={mine ? 'Your message' : 'Neo reply'} tokens={tokens}>
        <p className={`bubble body${mine ? ' mine' : ''}`}>{text}</p>
      </TokenTag>
    </div>
  );
}

function Settings({ dark, onDark }: { dark: boolean; onDark: (v: boolean) => void }) {
  const inspector = useInspector();
  return (
    <>
      <h1 className="display">Settings</h1>
      <div className="stack">
        <SettingsRow icon="moon" title="Dark mode" subtitle="Switches every token to the dark set" value={dark} onChange={onDark} />
        <SettingsRow
          icon="code"
          title="Token inspector"
          subtitle="Long-press any outlined component to see its tokens"
          value={inspector.on}
          onChange={inspector.setOn}
        />
        <SettingsRow icon="watch" title="Neo 1" subtitle="Connected · 82% battery" />
      </div>
    </>
  );
}

function SettingsRow(props: { icon: IconName; title: string; subtitle: string; value?: boolean; onChange?: (v: boolean) => void }) {
  return (
    <TokenTag label="Settings row" tokens={['card.bg', 'card.border', 'card.radius', 'card.padding', 'brand.primary', 'typography.label']}>
      <div className="card row">
        <Icon name={props.icon} />
        <div className="grow">
          <div className="label">{props.title}</div>
          <div className="caption muted">{props.subtitle}</div>
        </div>
        {props.value !== undefined && (
          <button
            role="switch"
            aria-checked={props.value}
            aria-label={props.title}
            className={`switch${props.value ? ' on' : ''}`}
            onClick={() => props.onChange?.(!props.value)}
          >
            <span className="thumb" />
          </button>
        )}
      </div>
    </TokenTag>
  );
}
