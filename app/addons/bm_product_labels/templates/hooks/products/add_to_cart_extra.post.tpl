{** bm_product_labels — add_to_cart_extra.post.tpl **}
{** Luxury label selector — shown on product detail page when allow_labels = Y **}

{if $product.bm_allow_labels === 'Y' && $bm_labels}

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,500;1,300;1,400&family=Montserrat:wght@300;400;500&display=swap" rel="stylesheet">

<style>
.bm-wrap{font-family:'Montserrat',sans-serif;font-weight:300;color:#1A1714;background:#FAF8F4;padding:2.5rem 2rem 2rem;border-top:1px solid rgba(184,150,90,.25);position:relative;margin-top:1.5rem}
.bm-wrap::before{content:'';position:absolute;top:0;left:2rem;right:2rem;height:1px;background:linear-gradient(90deg,transparent,#B8965A,transparent)}
.bm-section-label{font-family:'Montserrat',sans-serif;font-size:9px;font-weight:500;letter-spacing:.22em;text-transform:uppercase;color:#B8965A;margin-bottom:1rem}
.bm-heading{font-family:'Cormorant Garamond',serif;font-size:22px;font-weight:300;font-style:italic;color:#1A1714;margin-bottom:1.75rem;line-height:1.2}
.bm-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(110px,1fr));gap:10px;margin-bottom:1.5rem}
.bm-label-card{border:1px solid rgba(184,150,90,.25);background:#fff;padding:14px 10px 12px;cursor:pointer;transition:border-color .25s,background .25s,transform .2s;position:relative;text-align:center;display:flex;flex-direction:column;align-items:center;gap:8px}
.bm-label-card:hover{border-color:#D4AF72;transform:translateY(-2px)}
.bm-label-card.bm-active{border-color:#B8965A;background:#F5EDD8}
.bm-card-img{width:52px;height:52px;object-fit:cover;display:block}
.bm-card-name{font-family:'Cormorant Garamond',serif;font-size:13px;font-weight:400;color:#1A1714;line-height:1.3}
.bm-card-badge{font-size:9px;letter-spacing:.12em;text-transform:uppercase;color:#B8965A;font-family:'Montserrat',sans-serif;font-weight:400}
.bm-checkmark{position:absolute;top:7px;right:7px;width:16px;height:16px;background:#B8965A;display:flex;align-items:center;justify-content:center;opacity:0;transition:opacity .2s}
.bm-label-card.bm-active .bm-checkmark{opacity:1}
.bm-preview{border:1px solid rgba(184,150,90,.25);background:#fff;overflow:hidden;opacity:0;transform:translateY(8px);transition:opacity .35s,transform .35s;height:0;pointer-events:none}
.bm-preview.bm-visible{opacity:1;transform:translateY(0);height:auto;pointer-events:auto}
.bm-preview-inner{display:grid;grid-template-columns:140px 1fr}
.bm-preview-imgcol{background:#F0EDE6;display:flex;align-items:center;justify-content:center;padding:1.5rem;min-height:160px}
.bm-preview-body{padding:1.5rem 1.75rem;display:flex;flex-direction:column;justify-content:center;gap:12px}
.bm-preview-name{font-family:'Cormorant Garamond',serif;font-size:24px;font-weight:300;color:#1A1714;line-height:1.15}
.bm-preview-desc{font-size:12px;line-height:1.7;color:#6B6560;font-weight:300}
.bm-preview-specs{display:flex;flex-wrap:wrap;gap:6px}
.bm-spec-pill{border:1px solid rgba(184,150,90,.25);padding:4px 10px;font-size:10px;letter-spacing:.1em;text-transform:uppercase;color:#6B6560;font-family:'Montserrat',sans-serif;font-weight:400;background:#FAF8F4}
.bm-spec-pill strong{color:#8A6E3E;font-weight:500}
.bm-divider{width:32px;height:1px;background:linear-gradient(90deg,#B8965A,transparent);margin:8px 0 0}
.bm-none-btn{display:none;align-items:center;gap:6px;font-size:10px;letter-spacing:.15em;text-transform:uppercase;color:#6B6560;font-family:'Montserrat',sans-serif;font-weight:400;cursor:pointer;background:none;border:none;padding:0;margin-top:1rem;transition:color .2s}
.bm-none-btn:hover{color:#B8965A}
</style>

<div class="bm-wrap" id="bm_label_selector_wrap">
    <p class="bm-section-label">{__("bm_labels.personalisation")}</p>
    <h3 class="bm-heading">{__("bm_labels.select_label")}</h3>

    <div class="bm-grid" id="bm_card_grid">
        {foreach from=$bm_labels item="label"}
        <div class="bm-label-card"
             data-id="{$label.label_id}"
             data-name="{$label.name|escape}"
             data-description="{$label.description|escape}"
             data-image="{$label.image_url|escape}"
             data-material="{$label.material|escape}"
             data-shape="{$label.shape|escape}"
             data-length="{$label.length}"
             data-width="{$label.width}">
            <div class="bm-checkmark">
                <svg width="9" height="9" viewBox="0 0 9 9" fill="none" stroke="#fff" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="1.5,4.5 3.5,6.5 7.5,2"/>
                </svg>
            </div>
            {if $label.image_url}
                <img src="{$label.image_url|escape}" alt="{$label.name|escape}" class="bm-card-img" />
            {else}
                <svg width="52" height="52" viewBox="0 0 52 52" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect x="10" y="14" width="32" height="30" rx="1.5" stroke="#B8965A" stroke-width="1.2"/>
                    <circle cx="26" cy="14" r="3.5" stroke="#B8965A" stroke-width="1.2"/>
                    <line x1="16" y1="25" x2="36" y2="25" stroke="#B8965A" stroke-width="0.8"/>
                    <line x1="16" y1="31" x2="36" y2="31" stroke="#B8965A" stroke-width="0.8"/>
                    <line x1="16" y1="37" x2="28" y2="37" stroke="#B8965A" stroke-width="0.8"/>
                </svg>
            {/if}
            <span class="bm-card-name">{$label.name|escape}</span>
            <span class="bm-card-badge">{$label.material|escape}</span>
        </div>
        {/foreach}
    </div>

    <button class="bm-none-btn" id="bm_clear_btn" type="button">
        <svg width="10" height="10" viewBox="0 0 10 10" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round">
            <line x1="1" y1="1" x2="9" y2="9"/><line x1="9" y1="1" x2="1" y2="9"/>
        </svg>
        {__("bm_labels.remove_label")}
    </button>

    <div class="bm-preview" id="bm_label_preview" style="margin-top:1.5rem;">
        <div class="bm-preview-inner">
            <div class="bm-preview-imgcol" id="bm_preview_imgcol">
                <svg id="bm_preview_noimg" width="96" height="96" viewBox="0 0 96 96" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect x="20" y="12" width="56" height="72" rx="2" stroke="#B8965A" stroke-width="1"/>
                    <circle cx="48" cy="12" r="5" stroke="#B8965A" stroke-width="1"/>
                    <line x1="30" y1="36" x2="66" y2="36" stroke="#B8965A" stroke-width="0.75"/>
                    <line x1="30" y1="46" x2="66" y2="46" stroke="#B8965A" stroke-width="0.75"/>
                    <line x1="30" y1="56" x2="52" y2="56" stroke="#B8965A" stroke-width="0.75"/>
                </svg>
                <img id="bm_preview_img" src="" alt="" style="width:96px;height:96px;object-fit:contain;display:none;"/>
            </div>
            <div class="bm-preview-body">
                <div>
                    <p id="bm_preview_name" class="bm-preview-name"></p>
                    <div class="bm-divider"></div>
                </div>
                <p id="bm_preview_desc" class="bm-preview-desc"></p>
                <div class="bm-preview-specs" id="bm_preview_specs"></div>
            </div>
        </div>
    </div>

    <input type="hidden" name="product_data[bm_label_id]" id="bm_label_id_input" value="" />
</div>

<script>
(function(){
    var cards=document.querySelectorAll('.bm-label-card');
    var preview=document.getElementById('bm_label_preview');
    var clearBtn=document.getElementById('bm_clear_btn');
    var hidden=document.getElementById('bm_label_id_input');
    cards.forEach(function(card){
        card.addEventListener('click',function(){
            cards.forEach(function(c){c.classList.remove('bm-active');});
            card.classList.add('bm-active');
            var d=card.dataset;
            hidden.value=d.id;
            clearBtn.style.display='inline-flex';
            document.getElementById('bm_preview_name').textContent=d.name;
            document.getElementById('bm_preview_desc').textContent=d.description;
            var img=document.getElementById('bm_preview_img');
            var noimg=document.getElementById('bm_preview_noimg');
            if(d.image){img.src=d.image;img.style.display='block';noimg.style.display='none';}
            else{img.style.display='none';noimg.style.display='block';}
            document.getElementById('bm_preview_specs').innerHTML=
                '<div class="bm-spec-pill"><strong>{__("bm_labels.material")|escape:"javascript"}</strong> &nbsp;'+d.material+'</div>'+
                '<div class="bm-spec-pill"><strong>{__("bm_labels.shape")|escape:"javascript"}</strong> &nbsp;'+d.shape+'</div>'+
                '<div class="bm-spec-pill"><strong>{__("bm_labels.dimensions")|escape:"javascript"}</strong> &nbsp;'+d.length+' \u00D7 '+d.width+' mm</div>';
            preview.classList.add('bm-visible');
        });
    });
    clearBtn.addEventListener('click',function(){
        cards.forEach(function(c){c.classList.remove('bm-active');});
        hidden.value='';clearBtn.style.display='none';
        preview.classList.remove('bm-visible');
    });
})();
</script>

{/if}
