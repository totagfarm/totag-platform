import React from 'react';

const images = [
  '/assets/liberia-urban.jpg',
  '/assets/liberia-rural.jpg',
  '/assets/liberia-community.jpg'
];

export function App() {
  return (
    <div className="container">
      <header className="card" style={{display:'flex',justifyContent:'space-between',alignItems:'center'}}>
        <div style={{display:'flex',alignItems:'center',gap:12}}>
          <div style={{width:42,height:42,borderRadius:21,background:'linear-gradient(160deg,#d4a73b,#0a3d91)'}} />
          <div>
            <strong>CLISPConnect</strong>
            <div className="small">CLISP Public Registry Portal</div>
          </div>
        </div>
        <nav className="small">Registry · Pilot District #10 · Partners · Contact</nav>
      </header>

      <section className="hero">
        <div>
          <p className="section-title">Community Leadership Identification and Structuring Program</p>
          <h1 style={{fontSize:'3rem',margin:'0 0 12px'}}>Every Community, Recognized. Every Voice, Counted.</h1>
          <p className="small" style={{fontSize:'1.1rem',maxWidth:650}}>CLISP formalizes community leadership, builds a national registry, and powers weekly ground-truth reporting with CLISPConnect.</p>
          <div style={{marginTop:20}}>
            <button className="cta">Open the Registry</button>
            <button className="cta" style={{background:'transparent',border:'1px solid #d4a73b'}}>Pilot District #10</button>
          </div>
        </div>
        <div className="card">
          <h3 style={{marginTop:0}}>Liberia Community Gallery</h3>
          {images.map((img) => (
            <div key={img} style={{height:100,borderRadius:12,marginBottom:10,background:'linear-gradient(120deg,#0a3d91,#1d8f8a)',display:'flex',alignItems:'center',justifyContent:'center'}}>
              <span className="small">Image slot: {img}</span>
            </div>
          ))}
        </div>
      </section>

      <section className="metric-grid">
        {[
          ['Communities mapped', '242'],
          ['Leaders registered', '1,086'],
          ['Weekly reports', '398'],
          ['Training completion', '82%']
        ].map(([label, value]) => (
          <div key={label} className="metric">
            <div className="small">{label}</div>
            <div style={{fontSize:'1.5rem',fontWeight:700}}>{value}</div>
          </div>
        ))}
      </section>
    </div>
  );
}
