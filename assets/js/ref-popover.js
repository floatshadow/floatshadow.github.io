import {
  computePosition,
  flip,
  shift,
  offset,
  arrow,
  autoUpdate,
} from 'https://esm.sh/@floating-ui/dom@1?bundle';

const init = () => {
  const contentRoot = document.querySelector('.blog-post .page__content');
  if (!contentRoot) return;

  const popover = document.createElement('div');
  popover.className = 'ref-popover';
  popover.setAttribute('role', 'tooltip');
  popover.setAttribute('aria-hidden', 'true');

  const bodyEl = document.createElement('div');
  bodyEl.className = 'ref-popover__body';

  const arrowEl = document.createElement('div');
  arrowEl.className = 'ref-popover__arrow';

  popover.appendChild(bodyEl);
  popover.appendChild(arrowEl);
  document.body.appendChild(popover);

  let activeLink = null;
  let openTimer = null;
  let closeTimer = null;
  let cleanupAutoUpdate = null;

  const stripIds = (el) => {
    if (el.removeAttribute) el.removeAttribute('id');
    el.querySelectorAll('[id]').forEach((node) => node.removeAttribute('id'));
  };

  const trimDoiTrailingPunct = (raw) => {
    let doi = raw;
    while (doi.length > 0) {
      const ch = doi[doi.length - 1];
      if (ch === '.' || ch === ',' || ch === ';') {
        doi = doi.slice(0, -1);
      } else if (ch === ')') {
        const opens = (doi.match(/\(/g) || []).length;
        const closes = (doi.match(/\)/g) || []).length;
        if (closes > opens) {
          doi = doi.slice(0, -1);
        } else {
          break;
        }
      } else {
        break;
      }
    }
    return doi;
  };

  const linkifyDoi = (container) => {
    const walker = document.createTreeWalker(container, NodeFilter.SHOW_TEXT);
    const textNodes = [];
    let node;
    while ((node = walker.nextNode())) {
      if (node.parentElement && node.parentElement.closest('a')) continue;
      if (/doi:\s*10\.\S+/i.test(node.nodeValue)) {
        textNodes.push(node);
      }
    }
    textNodes.forEach((tn) => {
      const frag = document.createDocumentFragment();
      const text = tn.nodeValue;
      const re = /(doi:\s*)(10\.\S+)/gi;
      let last = 0;
      let m;
      while ((m = re.exec(text))) {
        const doi = trimDoiTrailingPunct(m[2]);
        const trailing = m[2].slice(doi.length);
        if (m.index > last) {
          frag.appendChild(document.createTextNode(text.slice(last, m.index)));
        }
        frag.appendChild(document.createTextNode(m[1]));
        const a = document.createElement('a');
        a.href = 'https://doi.org/' + encodeURIComponent(doi).replace(/%2F/gi, '/');
        a.target = '_blank';
        a.rel = 'noopener noreferrer';
        a.textContent = doi;
        frag.appendChild(a);
        if (trailing) {
          frag.appendChild(document.createTextNode(trailing));
        }
        last = m.index + m[0].length;
      }
      if (last < text.length) {
        frag.appendChild(document.createTextNode(text.slice(last)));
      }
      tn.parentNode.replaceChild(frag, tn);
    });
  };

  const resolvePreview = (link) => {
    const href = link.getAttribute('href');
    if (!href || href.length < 2 || href[0] !== '#') return null;

    const rawId = href.slice(1);
    let target = document.getElementById(rawId);
    if (!target) {
      try {
        target = document.getElementById(decodeURIComponent(rawId));
      } catch (_) {
        return null;
      }
    }
    if (!target || target.contains(link)) return null;
    if (/^H[1-6]$/.test(target.tagName)) return null;

    // 1. Bibliography citation (asciidoctor-bibtex or AsciiDoc [bibliography])
    if (
      link.closest('.citation') ||
      (target.tagName === 'A' && target.closest('p, li'))
    ) {
      const container = target.closest('p') || target.closest('li');
      if (!container) return null;
      const wrap = document.createElement('div');
      wrap.className = 'ref-popover__bib';
      const clone = container.cloneNode(true);
      clone.querySelectorAll('a[id]').forEach((a) => {
        if (!a.textContent.trim()) a.remove();
      });
      stripIds(clone);
      linkifyDoi(clone);
      wrap.appendChild(clone);
      return wrap;
    }

    // 2. MathJax equation reference (\eqref / \ref)
    const mjxContainer = target.closest('mjx-container');
    if (mjxContainer) {
      const wrap = document.createElement('div');
      wrap.className = 'ref-popover__math';
      const clone = mjxContainer.cloneNode(true);
      const origRow = target.closest('mjx-mtr, mjx-mlabeledtr');
      if (origRow) {
        const origRows = Array.from(mjxContainer.querySelectorAll('mjx-mtr, mjx-mlabeledtr'));
        const rowIdx = origRows.indexOf(origRow);
        if (rowIdx >= 0 && origRows.length > 1) {
          const clonedRows = clone.querySelectorAll('mjx-mtr, mjx-mlabeledtr');
          if (clonedRows[rowIdx]) {
            clonedRows[rowIdx].classList.add('ref-popover__eqn-active');
          }
        }
      }
      stripIds(clone);
      wrap.appendChild(clone);
      return wrap;
    }

    // 3. Footnote reference
    if (target.classList.contains('footnote') || rawId.startsWith('_footnotedef_')) {
      const wrap = document.createElement('div');
      wrap.className = 'ref-popover__footnote';
      const clone = target.cloneNode(true);
      clone.querySelectorAll('a[href^="#_footnoteref_"]').forEach((a) => a.remove());
      if (clone.firstChild && clone.firstChild.nodeType === Node.TEXT_NODE) {
        clone.firstChild.nodeValue = clone.firstChild.nodeValue.replace(/^\s*\.\s*/, '');
      }
      stripIds(clone);
      wrap.appendChild(clone);
      return wrap;
    }

    // 4. Figure / Table / Code Listing / Math Block / Admonition cross-reference
    if (
      target.matches(
        '.imageblock, table.tableblock, .listingblock, .stemblock, .admonitionblock'
      )
    ) {
      const wrap = document.createElement('div');
      wrap.className = 'ref-popover__block';
      const clone = target.cloneNode(true);
      stripIds(clone);
      wrap.appendChild(clone);
      return wrap;
    }

    return null;
  };

  const updatePosition = () => {
    const currentLink = activeLink;
    if (!currentLink || !currentLink.isConnected) {
      hide();
      return;
    }
    const refRect = currentLink.getBoundingClientRect();
    if (refRect.bottom < 0 || refRect.top > window.innerHeight) {
      hide();
      return;
    }

    computePosition(currentLink, popover, {
      placement: 'top',
      strategy: 'fixed',
      middleware: [
        offset(10),
        flip({ padding: 12 }),
        shift({ padding: 12 }),
        arrow({ element: arrowEl, padding: 12 }),
      ],
    }).then(({ x, y, placement, middlewareData }) => {
      if (activeLink !== currentLink) return;

      Object.assign(popover.style, {
        left: `${Math.round(x)}px`,
        top: `${Math.round(y)}px`,
      });
      popover.dataset.placement = placement;

      const { x: arrowX, y: arrowY } = middlewareData.arrow || {};
      const side = placement.split('-')[0];
      const staticSide = {
        top: 'bottom',
        right: 'left',
        bottom: 'top',
        left: 'right',
      }[side];

      Object.assign(arrowEl.style, {
        left: arrowX != null ? `${Math.round(arrowX)}px` : '',
        top: arrowY != null ? `${Math.round(arrowY)}px` : '',
        right: '',
        bottom: '',
        [staticSide]: '-5px',
      });
    });
  };

  const show = (link) => {
    const preview = resolvePreview(link);
    if (!preview) return;
    if (cleanupAutoUpdate) {
      cleanupAutoUpdate();
      cleanupAutoUpdate = null;
    }
    activeLink = link;
    bodyEl.innerHTML = '';
    bodyEl.appendChild(preview);
    popover.classList.add('is-visible');
    popover.setAttribute('aria-hidden', 'false');
    cleanupAutoUpdate = autoUpdate(link, popover, updatePosition);
  };

  const hide = () => {
    clearTimeout(openTimer);
    clearTimeout(closeTimer);
    if (cleanupAutoUpdate) {
      cleanupAutoUpdate();
      cleanupAutoUpdate = null;
    }
    activeLink = null;
    popover.classList.remove('is-visible');
    popover.setAttribute('aria-hidden', 'true');
  };

  const scheduleClose = () => {
    clearTimeout(openTimer);
    clearTimeout(closeTimer);
    closeTimer = setTimeout(hide, 240);
  };

  const getEligibleLink = (target) => {
    if (!target || !target.closest) return null;
    const link = target.closest('a[href^="#"]');
    if (!link || !contentRoot.contains(link)) return null;
    if (link.classList.contains('anchor')) return null;
    if (link.closest('#footnotes')) return null;
    return link;
  };

  contentRoot.addEventListener('pointerover', (e) => {
    if (e.pointerType === 'touch') return;
    const link = getEligibleLink(e.target);
    if (!link) return;
    clearTimeout(closeTimer);
    if (link === activeLink) return;
    clearTimeout(openTimer);
    openTimer = setTimeout(() => show(link), 160);
  });

  contentRoot.addEventListener('pointerout', (e) => {
    if (e.pointerType === 'touch') return;
    const link = getEligibleLink(e.target);
    if (!link) return;
    if (e.relatedTarget && (link.contains(e.relatedTarget) || popover.contains(e.relatedTarget))) {
      return;
    }
    scheduleClose();
  });

  contentRoot.addEventListener('click', (e) => {
    if (getEligibleLink(e.target) && activeLink) hide();
  });

  popover.addEventListener('mouseenter', () => {
    clearTimeout(openTimer);
    clearTimeout(closeTimer);
  });

  popover.addEventListener('mouseleave', (e) => {
    if (activeLink && e.relatedTarget && activeLink.contains(e.relatedTarget)) return;
    scheduleClose();
  });

  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && activeLink) hide();
  });
};

if (document.readyState === 'loading') {
  document.addEventListener('DOMContentLoaded', init);
} else {
  init();
}
