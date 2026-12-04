Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157ED606A33F
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+ldoNrM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d2Emyr8K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5jkxdr21nktysn1MK8azPp+UlDclhXTKfPjkDgbZpH0=; b=0+ldoNrMXTtk7jQFFQ8/AbvkEL
	mHbv7JX0sIrgcXo7Bp2FV/g+oygb2IkLmeN4p8NlSxAaIVjCbH7JZAngdR07MKZGd8gYuw+AM9qET
	+wq2XPv5RDSan1mpD0nE2pNHEMQM7ivIfZRdJe7yUVK+z66UanlWLklyz+rXjLEtTcxJA8af1p65V
	qmTBgOJMpdRsKsk6OqTQ6m4GyNzosoTxiwd3/caSe6yJUVfU6h0IOny7Rb/WTiZyWxaRLlj5ITWg7
	bR7TqIH7qEfjNpwz4eAqPxoFRq6BIPbeqSis0CBEQh5l6QuBaUFFRwAesb55mfwUxpIbALmYVFJaI
	3dS8yP1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONo-0000000H39v-0H4Z;
	Fri, 04 Dec 2026 08:11:08 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONj-0000000H37b-2LUQ
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:06 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so586619f8f.0
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371861; x=1796976661; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
        b=d2Emyr8Kaf/j7YQ+hmLBjJGcYWrFEkpXXo6RxWaBJsjFyiq3virNIK75CyJGozCT5r
         nrdEIJ9RU8F5YQQlgi+iCWZ10LYT/5XiGks/4fQi3+GmzRdp2hpy4mdKotbK22OGpxtV
         sDZ1TTOUgkGwvFuTbbmgMCV/j4IJbgiYrPzBbvoiw6dKNYMqoYUw0THFIfcVoe3jCQ9k
         scibShOnqq2vDnN5st3f3usYDyDd7lqQruKIuKbeC1Je+cy3+94+W45KyewedxGVNdXG
         FS4d5i0Phgj+VR0I4bb4YD5HTnJJhPv0z8xPDtQQgePBR+XBz/zTUaR632B1oEkRycKo
         UeAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371861; x=1796976661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
        b=ktt6bPXtvCCGji2kqVqxAagq6wnCskS+GWcso0fLgRfx3+4nhn8qE9xcu4RgLkIv3e
         JdHE7IIUvom+7Qxhu0bhqMaD4ErrVhmh/oPldmCMCix/SWlrICSRLoMES8gR17beBcZp
         Bo8kKxJsS6O27tZ3qT8i/uE+8PrIozgcEBdGz5wmKFYWr39h2f1l/S/NAiBsVTmD4XNN
         D0ez1xnvFbc6R5jfRQqlxzI1O3DBUpI82Cx15k4aBB1VM3M2rpAc/lo/9knk0hvmagwB
         xLmmcErxV/zavJpLoFMDIGAnJZwpTjzf9Vg6dDJ5k5a7dsdNqPpCqOkDrPfbn3U1J/QB
         HfEg==
X-Forwarded-Encrypted: i=1; AL+hErHFS3fWIXK0Ts57c1Nc6gzmdFL5epIzSVCVYzR0a3kQe5sFaqf8xpOYmjaIHAsfmRmsfhrBq4gXILpi0hAc@lists.infradead.org
X-Gm-Message-State: APuU4Z+QNAyN7P5JmFQyT33I+YsUO0bmvpdmMlT/xuRsYhpdrFh2WmPK
	IoWDm2Bj/R9tA1TnxyuqwAh2CHBluV0qiql9O4CX6w8SEpKXV+yaAnwz1q4PdN7AhWg=
X-Gm-Gg: AZFdTZcYhYTFnBlULewHDCdAKGa3B4L9x0DRT5AElEWuvyxlaTdbqCbcsNEKU4VL75H
	Kwp2aFwyj/d+L+Bma7PGFDI2QdzL9Xq1JCbjWLldy9DKc8IZLxqNPNmgj5wfuc7bI811VWs7yMu
	p2dwxBbyRBPZ2K+8us6y/B73EYDO1dygePzSVMk5+dWINBEHO5x0zJ8zFj6WZERE349OQxfTtyd
	daDCjw/BdU2aW4nz4fKO95vTFPPpt56KNvpoC7INPfYM3MOvj22l3V87WMXImXsS5+noFHn7dsG
	UYqQgbYzE8S2ovx3I/q/QH2U+v8/+IKy4wk+PeVbkoXJ7H8KVQMvrXjLk2UI/3FzQwoplmchnLf
	2p323tTVCYYvMxTjXSG5vS1Kh526EDfEpNArfEfoFb53X5BnWV9W7d61bdltOxvzh21vfmfnqzG
	sVkCbRQ3XnLR8YTyOAkvye4KF7o2bcJR0dal+TcE/j6k75g05uikFvusMnWs5ASekj3RfOdbZfx
	iOo/PB2OZNa8GR+4NbQsVRM49Gr2o6aUeLYfW0ECVfTZh4lwAHJTXaw1UXvIT+dUQ+AdhX/wIpn
	xkrBoQZ+Xipr0uDCO2Bi+7qtvNlUQ89KndubfRmTGGC8Nc8VbDQ=
X-Received: by 2002:a05:6000:240f:b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4d1ead4f8b9mr2518330f8f.38.1796371861627;
        Fri, 04 Dec 2026 00:11:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:01 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:02 +0100
Subject: [PATCH v4 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=2590;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3IbULi5BZthASJS7eKek8t7j+MRvPpSCr8G7p+qQBXE=;
 b=FIId/vPB43yQjFVCsZ7L7NQe39Oaa0towRZKjx0ONWtLjfaLWay1NPGg42a9CW3Ban22osYBn
 P2Ie+Tv0firAu+wVFRzFzScGxnD89qFQZbCLQruQ4Nli+9xBFwptVnc
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001103_788431_57815672 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Reject unaligned scanout addresses, since the canvas rounds them up and
the AFBC decoder requires aligned headers.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..30afeadc7e01 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -77,7 +77,12 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 {
 	struct drm_plane_state *new_plane_state = drm_atomic_get_new_plane_state(state,
 										 plane);
+	struct meson_plane *meson_plane = to_meson_plane(plane);
+	struct drm_framebuffer *fb = new_plane_state->fb;
+	struct drm_gem_dma_object *gem;
 	struct drm_crtc_state *crtc_state;
+	u32 alignment = 8;
+	int ret;
 
 	if (!new_plane_state->crtc)
 		return 0;
@@ -92,11 +97,23 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	 * - Upscaling up to 5x, vertical and horizontal
 	 * - Final coordinates must match crtc size
 	 */
-	return drm_atomic_helper_check_plane_state(new_plane_state,
-						   crtc_state,
-						   FRAC_16_16(1, 5),
-						   DRM_PLANE_NO_SCALING,
-						   false, true);
+	ret = drm_atomic_helper_check_plane_state(new_plane_state,
+						  crtc_state,
+						  FRAC_16_16(1, 5),
+						  DRM_PLANE_NO_SCALING,
+						  false, true);
+	if (ret || !new_plane_state->visible)
+		return ret;
+
+	if (fb->modifier != DRM_FORMAT_MOD_LINEAR)
+		alignment = meson_vpu_is_compatible(meson_plane->priv,
+						    VPU_COMPATIBLE_G12A) ? 64 : 16;
+
+	gem = drm_fb_dma_get_gem_obj(fb, 0);
+	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
+		return -EINVAL;
+
+	return 0;
 }
 
 #define MESON_MOD_AFBC_VALID_BITS (AFBC_FORMAT_MOD_BLOCK_SIZE_16x16 |	\
@@ -363,7 +380,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
