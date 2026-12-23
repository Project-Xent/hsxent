#include <xent/xent_display.h>
#include <fluxent/flux_app.h>
#include <fluxent/flux_controls.h>
#include <fluxent/flux_host.h>
#include <fluxent/flux_window.h>
#include <xtk/xtk.h>
#include <xtk/xtk_catalog.h>
#include <xtk/xtk_scene.h>

#include <stdlib.h>

static XtkNodeRef ref(int kind, uint64_t value) {
	if (kind == XTK_REF_EXISTING) return xtk_ref_existing(( XtkCtrl ) value);
	if (kind == XTK_REF_LOCAL) return xtk_ref_local(( XtkLocalId ) value);
	return xtk_ref_none();
}

static XtkValue value(int kind, int64_t i, double d, char const *s, uint32_t len) {
	XtkValue v = {.kind = ( XtkValueKind ) kind};
	switch (kind) {
	case XTK_VALUE_BOOL     : v.u.b = i != 0; break;
	case XTK_VALUE_I32      : v.u.i32 = ( int32_t ) i; break;
	case XTK_VALUE_F32      : v.u.f32 = ( float ) d; break;
	case XTK_VALUE_F64      : v.u.f64 = d; break;
	case XTK_VALUE_ENUM     : v.u.u32 = ( uint32_t ) i; break;
	case XTK_VALUE_COLOR    : v.u.color.rgba = ( uint32_t ) i; break;
	case XTK_VALUE_RESOURCE : v.u.resource = ( XtkResource ) i; break;
	case XTK_VALUE_STRING :
		v.u.string.data = ( char * ) s;
		v.u.string.len  = len;
		break;
	case XTK_VALUE_BYTES :
		v.u.bytes.data = ( uint8_t * ) s;
		v.u.bytes.len  = len;
		break;
	default : break;
	}
	return v;
}

XtkScene *hsx_scene_new(XtkHost *host) {
	XtkScene *scene = malloc(sizeof(*scene));
	if (scene) *scene = xtk_scene_fromhost(host);
	return scene;
}

void    hsx_scene_free(XtkScene *scene) { free(scene); }

XtkTxn *hsx_txn_begin(XtkScene *scene) {
	XtkTxn *txn = malloc(sizeof(*txn));
	if (txn && xtk_txn_begin(scene, txn)) return txn;
	free(txn);
	return NULL;
}

XtkBatchResult *hsx_txn_commit(XtkTxn *txn, int32_t *diag) {
	XtkBatchDiag    d      = {0};
	XtkBatchResult *result = xtk_txn_commit(txn, &d);
	diag [0]               = ( int32_t ) d.stage;
	diag [1]               = ( int32_t ) d.error;
	diag [2]               = ( int32_t ) d.failed_op;
	free(txn);
	return result;
}

void hsx_txn_abort(XtkTxn *txn) {
	xtk_txn_abort(txn);
	free(txn);
}

XtkPropPatch *hsx_patches(uint32_t count) { return calloc(count ? count : 1u, sizeof(XtkPropPatch)); }

void          hsx_patch(
  XtkPropPatch *patches, uint32_t index, uint32_t id, int kind, int64_t i, double d, char const *s, uint32_t len
) {
	patches [index] = (XtkPropPatch) {.id = id, .value = value(kind, i, d, s, len)};
}

XtkLocalId hsx_create(
  XtkTxn *txn, uint32_t type, int pk, uint64_t pv, int bk, uint64_t bv, XtkPropPatch const *props, uint32_t count
) {
	return xtk_txn_create(txn, type, ref(pk, pv), ref(bk, bv), props, count);
}

bool hsx_set(
  XtkTxn *txn, uint64_t ctrl, uint32_t id, int kind, int64_t i, double d, char const *s, uint32_t len, uint64_t source,
  uint64_t revision
) {
	XtkChangeStamp stamp = {.source = source, .revision = revision};
	return xtk_txn_set(txn, xtk_ref_existing(ctrl), id, value(kind, i, d, s, len), stamp);
}

bool hsx_reset(XtkTxn *txn, uint64_t ctrl, uint32_t type, uint32_t id, int kind) {
	XtkValue v = xtk_prop_default(type, id, ( XtkValueKind ) kind);
	return xtk_txn_set(txn, xtk_ref_existing(ctrl), id, v, (XtkChangeStamp) {0});
}

bool hsx_drop(XtkTxn *txn, uint64_t ctrl) { return xtk_txn_drop(txn, xtk_ref_existing(ctrl)); }

bool hsx_move(XtkTxn *txn, uint64_t parent, int ck, uint64_t cv, int bk, uint64_t bv) {
	return xtk_txn_move(txn, xtk_ref_existing(parent), ref(ck, cv), ref(bk, bv));
}

XtkSubRef hsx_on(XtkTxn *txn, int kind, uint64_t target, uint32_t event, XtkEventFn fn, void *arg) {
	uint32_t phases = (event == XTK_EVENT_KEY_DOWN || event == XTK_EVENT_KEY_UP)
	                  ? (XTK_EVENT_PHASE_MASK_TARGET | XTK_EVENT_PHASE_MASK_BUBBLE)
	                  : XTK_EVENT_PHASE_MASK_TARGET;
	return xtk_txn_on(txn, ref(kind, target), event, phases, fn, arg);
}

XtkCtrl  hsx_result_control(XtkBatchResult const *result, uint32_t local) { return result->controls [local].control; }

XtkSubId hsx_result_sub(XtkBatchResult const *result, uint32_t token) { return result->subscriptions [token].id; }

FluxApp *hsx_app_create(wchar_t const *title, int width, int height, int theme, int backdrop) {
	FluxAppCfg cfg = {
	  .title    = title,
	  .width    = width,
	  .height   = height,
	  .theme    = ( FluxThemeMode ) theme,
	  .backdrop = ( FluxBackdropType ) backdrop,
	};
	flux_controls_all();
	return flux_app_create(&cfg);
}

static void *hsx_hot_slot;

void        *hsx_hot_get(void) { return hsx_hot_slot; }

void         hsx_hot_set(void *slot) { hsx_hot_slot = slot; }

bool         hsx_setitems(XtkTxn *txn, int kind, uint64_t target, char const *const *items, int count) {
	return xtk_txn_setitems(txn, ref(kind, target), items, count);
}

bool hsx_settabs(
  XtkTxn *txn, int kind, uint64_t target, char const *const *icons, char const *const *labels,
  uint8_t const *not_closable, int count
) {
	XtkTabDesc *tabs = calloc(count > 0 ? ( size_t ) count : 1u, sizeof(*tabs));
	if (!tabs) return false;
	for (int i = 0; i < count; i++)
		tabs [i] = (XtkTabDesc) {.icon = icons [i], .label = labels [i], .not_closable = not_closable [i] != 0};
	bool ok = xtk_txn_settabs(txn, ref(kind, target), tabs, count);
	free(tabs);
	return ok;
}

bool hsx_setselitems(
  XtkTxn *txn, int kind, uint64_t target, char const *const *texts, char const *const *icons, uint8_t const *disabled,
  int count
) {
	XtkSelectorItem *items = calloc(count > 0 ? ( size_t ) count : 1u, sizeof(*items));
	if (!items) return false;
	for (int i = 0; i < count; i++)
		items [i] = (XtkSelectorItem) {.text = texts [i], .icon = icons [i], .disabled = disabled [i]};
	bool ok = xtk_txn_setselitems(txn, ref(kind, target), items, count);
	free(items);
	return ok;
}

bool hsx_setsegitems(
  XtkTxn *txn, int kind, uint64_t target, char const *const *texts, char const *const *icons, char const *const *tips,
  uint8_t const *disabled, int count
) {
	XtkSegmentedItem *items = calloc(count > 0 ? ( size_t ) count : 1u, sizeof(*items));
	if (!items) return false;
	for (int i = 0; i < count; i++)
		items [i]
		  = (XtkSegmentedItem) {.text = texts [i], .icon = icons [i], .tip = tips [i], .disabled = disabled [i] != 0};
	bool ok = xtk_txn_setsegitems(txn, ref(kind, target), items, count);
	free(items);
	return ok;
}

bool hsx_setnav(
  XtkTxn *txn, int kind, uint64_t target, int32_t const *fields, char const *const *icons, char const *const *labels,
  char const *const *badge_icons, int count, int titlebar, char const *title
) {
	XtkNavItemDesc *items = calloc(count > 0 ? ( size_t ) count : 1u, sizeof(*items));
	if (!items) return false;
	for (int i = 0; i < count; i++) {
		int32_t const *f = &fields [i * 4];
		items [i]        = (XtkNavItemDesc) {
		  .kind        = ( XtkNavKind ) f [0],
		  .icon        = icons [i],
		  .label       = labels [i],
		  .expanded    = (f [1] & 1) != 0,
		  .unrealized  = (f [1] & 2) != 0,
		  .has_badge   = (f [1] & 4) != 0,
		  .badge_mode  = ( XtkBadgeMode ) f [2],
		  .badge_value = f [3],
		  .badge_icon  = badge_icons [i],
		};
	}
	XtkNavDesc desc = {.items = items, .nitem = count, .window_title_bar = ( uint8_t ) titlebar, .app_title = title};
	bool       ok   = xtk_txn_setnav(txn, ref(kind, target), &desc);
	free(items);
	return ok;
}

static FluxApp *hsx_live;

void            hsx_live_set(FluxApp *app) { hsx_live = app; }

bool            hsx_set_backdrop(int backdrop) {
	if (!hsx_live) return false;
	flux_window_setbackdrop(flux_app_window(hsx_live), backdrop);
	return true;
}

int hsx_nav_transition(int prev, int next, int mode) {
	return ( int ) xtk_nav_transition(prev, next, ( XtkNavPaneMode ) mode);
}

bool hsx_settree(
  XtkTxn *txn, int kind, uint64_t target, int count, char const *const *texts, char const *const *icons,
  uint8_t const *flags, int32_t const *depths
) {
	size_t           n     = count > 0 ? ( size_t ) count : 0u;
	XtkTreeNodeDesc *nodes = calloc(n + 1u, sizeof(*nodes));
	size_t          *owner = calloc(n + 1u, sizeof(*owner));
	size_t          *stack = calloc(n + 1u, sizeof(*stack));
	size_t          *first = calloc(n + 2u, sizeof(*first));
	size_t          *used  = calloc(n + 1u, sizeof(*used));
	bool             ok    = nodes && owner && stack && first && used;
	for (size_t i = 0; ok && i < n; i++) {
		owner [i]          = depths [i] > 0 ? stack [depths [i] - 1] : 0u;
		stack [depths [i]] = i + 1u;
		first [owner [i] + 1u]++;
	}
	for (size_t i = 0; ok && i <= n; i++) first [i + 1u] += first [i];
	for (size_t i = 0; ok && i < n; i++)
		nodes [first [owner [i]] + used [owner [i]]++] = (XtkTreeNodeDesc) {
		  .text        = texts [i],
		  .icon        = icons [i],
		  .expanded    = (flags [i] & 1u) != 0,
		  .disabled    = (flags [i] & 2u) != 0,
		  .checked     = (flags [i] & 4u) != 0,
		  .unrealized  = (flags [i] & 8u) != 0,
		  .children    = &nodes [first [i + 1u]],
		  .child_count = ( int32_t ) (first [i + 2u] - first [i + 1u]),
		};
	if (ok) {
		XtkTreeDesc tree = {.roots = nodes, .nroot = ( int32_t ) first [1]};
		ok               = xtk_txn_settree(txn, ref(kind, target), &tree);
	}
	free(nodes);
	free(owner);
	free(stack);
	free(first);
	free(used);
	return ok;
}

static void      hsx_redraw(void *app) { flux_app_redraw(( FluxApp * ) app); }

bool             hsx_wake(FluxApp *app) { return flux_app_invoke(app, hsx_redraw, app); }

static XentColor hsx_col(uint32_t rgba) {
	return xent_color_rgba(
	  ( uint8_t ) ((rgba >> 24) & 0xffu), ( uint8_t ) ((rgba >> 16) & 0xffu), ( uint8_t ) ((rgba >> 8) & 0xffu),
	  ( uint8_t ) (rgba & 0xffu)
	);
}

static XentRect hsx_rect(float x, float y, float w, float h) { return (XentRect) {x, y, w, h}; }

XentDlBuilder  *hsx_dl_begin(void) { return xent_dl_begin(); }

void            hsx_dl_abort(XentDlBuilder *b) { xent_dl_abort(b); }

void            hsx_dl_fillrect(XentDlBuilder *b, float x, float y, float w, float h, uint32_t color) {
	xent_dl_fillrect(b, hsx_rect(x, y, w, h), hsx_col(color));
}

void hsx_dl_strokerect(XentDlBuilder *b, float x, float y, float w, float h, uint32_t color, float width) {
	xent_dl_strokerect(b, hsx_rect(x, y, w, h), hsx_col(color), width);
}

void hsx_dl_fillrrect(XentDlBuilder *b, float x, float y, float w, float h, float rx, float ry, uint32_t color) {
	xent_dl_fillrrectxy(b, hsx_rect(x, y, w, h), rx, ry, hsx_col(color));
}

void hsx_dl_strokerrect(
  XentDlBuilder *b, float x, float y, float w, float h, float rx, float ry, uint32_t color, float width
) {
	xent_dl_strokerrectxy(b, hsx_rect(x, y, w, h), rx, ry, hsx_col(color), width);
}

void hsx_dl_fillrectgrad(
  XentDlBuilder *b, float x, float y, float w, float h, float x0, float y0, float x1, float y1, float s0, float s1,
  uint32_t c0, uint32_t c1
) {
	XentLinearGrad g = {x0, y0, x1, y1, s0, s1, hsx_col(c0), hsx_col(c1)};
	xent_dl_fillrectgrad(b, hsx_rect(x, y, w, h), &g);
}

void hsx_dl_fillellipse(XentDlBuilder *b, float x, float y, float w, float h, uint32_t color) {
	xent_dl_fillellipse(b, hsx_rect(x, y, w, h), hsx_col(color));
}

void hsx_dl_strokeellipse(XentDlBuilder *b, float x, float y, float w, float h, uint32_t color, float width, int cap) {
	xent_dl_strokeellipse(b, hsx_rect(x, y, w, h), hsx_col(color), width, ( XentStrokeCap ) cap);
}

void hsx_dl_strokeline(XentDlBuilder *b, float x0, float y0, float x1, float y1, uint32_t color, float width, int cap) {
	xent_dl_strokeline(b, x0, y0, x1, y1, hsx_col(color), width, ( XentStrokeCap ) cap);
}

uint32_t hsx_dl_pathbegin(XentDlBuilder *b) { return xent_dl_pathbegin(b); }

void     hsx_dl_pathmove(XentDlBuilder *b, float x, float y) { xent_dl_pathmove(b, x, y); }

void     hsx_dl_pathline(XentDlBuilder *b, float x, float y) { xent_dl_pathline(b, x, y); }

void     hsx_dl_pathquad(XentDlBuilder *b, float cx, float cy, float x, float y) { xent_dl_pathquad(b, cx, cy, x, y); }

void     hsx_dl_pathcubic(XentDlBuilder *b, float c1x, float c1y, float c2x, float c2y, float x, float y) {
	xent_dl_pathcubic(b, c1x, c1y, c2x, c2y, x, y);
}

void hsx_dl_patharc(XentDlBuilder *b, float rx, float ry, float rot, bool large_arc, bool sweep_cw, float x, float y) {
	xent_dl_patharc(b, rx, ry, rot, large_arc, sweep_cw, x, y);
}

void hsx_dl_pathclose(XentDlBuilder *b) { xent_dl_pathclose(b); }

void hsx_dl_fillpath(XentDlBuilder *b, uint32_t pid, int rule, uint32_t color) {
	xent_dl_fillpath(b, pid, ( XentFillRule ) rule, hsx_col(color));
}

void hsx_dl_fillpathgrad(
  XentDlBuilder *b, uint32_t pid, int rule, float x0, float y0, float x1, float y1, float s0, float s1, uint32_t c0,
  uint32_t c1
) {
	XentLinearGrad g = {x0, y0, x1, y1, s0, s1, hsx_col(c0), hsx_col(c1)};
	xent_dl_fillpathgrad(b, pid, ( XentFillRule ) rule, &g);
}

void hsx_dl_strokepath(
  XentDlBuilder *b, uint32_t pid, float w, float miter, float doff, int scap, int ecap, int dcap, int join,
  float const *dashes, uint32_t ndash, uint32_t color
) {
	XentStrokeStyle st = {
	  w,
	  miter,
	  doff,
	  ( XentStrokeCap ) scap,
	  ( XentStrokeCap ) ecap,
	  ( XentStrokeCap ) dcap,
	  ( XentStrokeJoin ) join,
	  dashes,
	  ndash,
	};
	xent_dl_strokepath(b, pid, &st, hsx_col(color));
}

void hsx_dl_strokepathgrad(
  XentDlBuilder *b, uint32_t pid, float w, float miter, float doff, int scap, int ecap, int dcap, int join,
  float const *dashes, uint32_t ndash, float x0, float y0, float x1, float y1, float s0, float s1, uint32_t c0,
  uint32_t c1
) {
	XentStrokeStyle st = {
	  w,
	  miter,
	  doff,
	  ( XentStrokeCap ) scap,
	  ( XentStrokeCap ) ecap,
	  ( XentStrokeCap ) dcap,
	  ( XentStrokeJoin ) join,
	  dashes,
	  ndash,
	};
	XentLinearGrad g = {x0, y0, x1, y1, s0, s1, hsx_col(c0), hsx_col(c1)};
	xent_dl_strokepathgrad(b, pid, &st, &g);
}

void hsx_dl_pushclip(XentDlBuilder *b, float x, float y, float w, float h) {
	xent_dl_pushcliprect(b, hsx_rect(x, y, w, h));
}

void     hsx_dl_popclip(XentDlBuilder *b) { xent_dl_popclip(b); }

void     hsx_dl_pushopacity(XentDlBuilder *b, float opacity) { xent_dl_pushopacity(b, opacity); }

void     hsx_dl_popopacity(XentDlBuilder *b) { xent_dl_popopacity(b); }

uint8_t *hsx_dl_finish(XentDlBuilder *b, uint32_t *out_len) {
	if (out_len) *out_len = 0u;
	XentDl *dl = xent_dl_end(b);
	if (!dl) return NULL;
	size_t   need = xent_dl_encode(dl, NULL, 0u);
	uint8_t *buf  = need ? malloc(need) : NULL;
	if (buf && need) xent_dl_encode(dl, buf, need);
	xent_dl_free(dl);
	if (buf && out_len) *out_len = ( uint32_t ) need;
	return buf;
}

void hsx_dl_freebuf(uint8_t *buf) { free(buf); }
