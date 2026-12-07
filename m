Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6694606A681
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A0TavH3i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kYcDq05q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WmLE4LUW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cuXEnqpkJST1uHxvTcSZghdx9MeUb1tenwsWlTPqHEg=; b=A0TavH3iwBtUjGUyEkN1eyrqti
	l2z8qiSJRHJeWZ4U6azyBWgFzqkOcjRTDGZa9XiA2QjDkZYHJoz2Zsd5FeX3P8/zN5No0GDLhWgiK
	Z6j7KGJJc6vQKwn1FigNOj93Aw/bA9eSeRgQVbVk7sZjnvYpWfuSkGJonX5CALPok2aESlrEDpwBq
	R49upP9P/HOFlQzKIWFs0uN/mIlqMhrhp85gDXQj6kYpKlrEmFXxB93XdBiBJPRBk+SEAnbh7ciFY
	cPYjnz3LrwqHR3+OsUPFsv6il9zLwV06+zTiKoquWHzf05PnP2qqMHPCdldo1LNf75TdXUVsOs9DN
	UR44zZMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJy-00000006OzH-1EMg;
	Mon, 07 Dec 2026 16:12:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJp-00000006OhC-204s
	for linux-amlogic@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:12:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=; b=kYcDq05qNd4awRNy02d/ud6BWx
	5Dcly0vXGHpQQJaq/NI+hPA0B06yX+D5jC9saowYZQ7FKofzLQwt5WOFGO9nez+o1POnngsLxuwjE
	m+S3gSiz7vxRDTgG1LS6mXWeek93T7VSCT/Bj3olpr+R3WR3XW3X1052VMbGLdUrTONQB0LYcwx9C
	21yi1O7rByAdNlT7S07KR/4p+AylwaVApeFURVzDeSqMh6Rt5So1SRM19q1+I45S3tsND069GTpFU
	fz8qO5AmC8Pxht+hLUr/dkCKv65rfzByiA40KXA8H1a17wozZZVgErFop8MkcYbd5oGdIP4xTug5n
	02Z/ODgg==;
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJj-0000000Gaee-2OOh
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:59 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2429691f8f.3
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659913; x=1797264713; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
        b=WmLE4LUWO0PVp1runJVQLFd2iZtpi/I3KRGNDxCgqSHWV+6iHtb1/6O9V6ZZcnkJHN
         uOfzv77bCaNBMDmBbrfoCOa+hAUqxwnrSo1H8nbr+qc5MQ7vwHDB+HkI2fWAHFAbw/sX
         8mzMIZAcsXVtFynDlS/Pe3Z70jo7zb/JNwR4Xe7II9h4ODZeITzfJmxx74MNlre8EW51
         BYamoxYTPdPVpcGfNlydMRX4OCDZbFwW2RekhFx8v27K4dkU1wUB63LjWRVbjY5qKOQ8
         Z8iJPxqJ+TLRCFqSSZMGV2m3COQFa26Kq6HPBXA++sBYGL2OZ5Zi039SGPbHtxuX0eiC
         HuOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659913; x=1797264713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
        b=u3DWhxZ64sP4x+kV2Z6dSqA1TRvtKyRo/P8M5VMcuEv6Dsc8KQjO104CaZ96fZ0gP7
         lBB/oWKZw+4oSetKK3NZ6gTvqgxYf0dNOvUaAmXh2DBKn/iVqNfqYaaIM3YJnoqV1qZk
         2/Hrjowi9wZoGjEGy/pnqO8/CeorbefDU6tOVO+KbLTDjpevlzeDMPEusdZXK/Hoqy66
         1j7vVCzfbAK95Oy4drCrjqH1V3DfIfch9Do7/K2YM0ics1lXZTtzMKDNklp9V2/5ooVw
         BFPl6rx8RGD+QLsRRpuD+TngTPUJe2i25Iv3cRDVoP/FLpu6GVIoOTGrD4O7j8O7EORh
         zAsQ==
X-Forwarded-Encrypted: i=1; AL+hErFnTW0Ve5FIqjw7YW7brLMqC3HxIbu6rLqf5BTsox4u/OFUVnERO3YtMPcq2p/4+JzivtOkhJvWPItMTaVo@lists.infradead.org
X-Gm-Message-State: APuU4Z+m/KH7Nw63V+wUBgKgwJRtxiHQUx9ZFYbtkaCd8K33L394ameX
	naeb+DQ4M4KWdttdMJJC+pDoIiBTdRTTp1oMKULvIBNwoufLutmI/exl2ivedOx3XgLH2shoRCE
	60BxW
X-Gm-Gg: AZFdTZezuAaCyMp+Me5Lpk4KrI5LYn7S4P01oKUO/PWYob8Zh7KgUG4hnQ8EDgslA00
	yx577X/yS96PA50BDaRWyVlRWpjggS6Qgs0HToXvMGi0zcpurdUVtwP7/mXz7bsbFM4ratpragd
	y4ewtb74Qk+O6bvM8wgt0k5pnG3XSLGV2dSjczmTCY3XjHUh1a3FFUpJRCtQuLHETNQMYEHK0sm
	oMtZw8FS2DpscdHwBoZwc8ljlYSSuOV+aMEkOFEWtYgHtWJi5iKi1e+EkJkNWAwKyc5gWC9932m
	hUX1gkGn1inkgSB00nUQ+hGcXebMyyffxSUY/p6668aWsurf92L/PegaVK2O0Q4KM/TbFNU0X79
	27uZ9QcIzLgNvY6NC0SHwpoLJxV7PBGZIe+XJoiC72nCCGvsulg1pgTeIAxCPc+jT7Boepi4B1R
	d3KBwf5zRhliiSKDLw/P1tNcyf3MDWLozRbJ+hR4zyOtwHTcm1lChzOJANgcPECSYlbbX/VE9Md
	euGy6a2GD3jrnkEHWaQAXGSYekhmJIHD29Fk2BjeaqLhvGAYAZnWoXWlxFpw1gqHjl5eogu9d8A
	9mEPy7+revleTewlVFJPsBGoCsR6J08gr26vMvoM+bPo6kO897A=
X-Received: by 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr97622675e9.24.1796659913415;
        Mon, 07 Dec 2026 08:11:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:52 +0100
Subject: [PATCH v5 08/11] drm/meson: publish pending plane updates with the
 flip event
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=11492;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=WRgUe76p2e213P+1rYAD8l1LsHDKcHLRGnKNHhmlB4g=;
 b=jcOU4/XYAMcopNWK5579UW0JE8JB4nMqqt4ZBJOTMtFus2v1ZvJh1vmqIMtpA1DkpxlZ8Cdxf
 jfNHHgz8DtQCd4WNauKg96U2xWgSNpwi1JVLrx8Vo8MruWNC4Olmv05
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161155_672251_F9AB5FE2 
X-CRM114-Status: GOOD (  21.35  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A vblank between atomic_begin and atomic_flush can send the flip event
while the hardware is still scanning out the old framebuffer.

Queue the event with the plane updates in atomic_flush and send it
after the IRQ programs OSD and VD1. Wait for flip completion before
reusing the register cache or releasing the old framebuffer. On CVBS
disable, stop ENCI before completing the pending flip.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c         | 70 +++++++++++++++++-------------
 drivers/gpu/drm/meson/meson_drv.c          | 47 +++++++++++++++++++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c |  3 ++
 drivers/gpu/drm/meson/meson_overlay.c      |  5 ++-
 drivers/gpu/drm/meson/meson_plane.c        |  1 +
 5 files changed, 93 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..b92fed015c39 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -52,7 +52,7 @@ static int meson_crtc_enable_vblank(struct drm_crtc *crtc)
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
 
-	meson_crtc->vsync_disabled = false;
+	WRITE_ONCE(meson_crtc->vsync_disabled, false);
 	meson_venc_enable_vsync(priv);
 
 	return 0;
@@ -64,7 +64,7 @@ static void meson_crtc_disable_vblank(struct drm_crtc *crtc)
 	struct meson_drm *priv = meson_crtc->priv;
 
 	if (!meson_crtc->vsync_forced) {
-		meson_crtc->vsync_disabled = true;
+		WRITE_ONCE(meson_crtc->vsync_disabled, true);
 		meson_venc_disable_vsync(priv);
 	}
 }
@@ -163,6 +163,18 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
 }
 
+static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
+{
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+
+	if (!meson_crtc->event)
+		return;
+
+	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
+	drm_crtc_vblank_put(crtc);
+	meson_crtc->event = NULL;
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -177,10 +189,11 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
+	meson_crtc_send_pending_event(crtc);
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -213,6 +226,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
@@ -224,44 +238,33 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 }
 
-static void meson_crtc_atomic_begin(struct drm_crtc *crtc,
+static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
 	unsigned long flags;
 
-	if (crtc->state->event) {
+	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
-		spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	priv->viu.vd1_commit = priv->viu.vd1_enabled;
+	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
-		spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 		crtc->state->event = NULL;
 	}
-}
-
-static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
-				    struct drm_atomic_commit *state)
-{
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].commit = true;
-	priv->viu.vd1_commit = true;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_crtc_atomic_enable,
 	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
 	.atomic_disable	= meson_g12a_crtc_atomic_disable,
@@ -340,7 +343,9 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	struct drm_pending_vblank_event *event = NULL;
 	unsigned long flags;
+	bool vsync_disabled;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
@@ -400,11 +405,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
-
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = false;
 
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
@@ -672,19 +674,27 @@ void meson_crtc_irq(struct meson_drm *priv)
 		if (meson_crtc->enable_vd1)
 			meson_crtc->enable_vd1(priv);
 
-		priv->viu.vd1_commit = false;
 	}
+	priv->viu.vd1_commit = false;
 
-	if (meson_crtc->vsync_disabled)
+	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
+	/* Complete only the event associated with the updates just applied. */
+	if (!vsync_disabled) {
+		event = meson_crtc->event;
+		meson_crtc->event = NULL;
+	}
+
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
+	if (vsync_disabled)
 		return;
 
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	if (meson_crtc->event) {
-		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
+	if (event) {
+		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
-		meson_crtc->event = NULL;
 	}
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 9a766993c201..0f1552cd1875 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -17,6 +17,7 @@
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/clients/drm_client_setup.h>
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -109,14 +110,56 @@ meson_fb_create(struct drm_device *dev, struct drm_file *file,
 	return ERR_PTR(ret);
 }
 
+static int meson_atomic_commit(struct drm_device *dev,
+			       struct drm_atomic_commit *state, bool nonblock)
+{
+	struct drm_crtc_state *old, *new;
+	struct drm_crtc *crtc;
+	int i, ret;
+
+	/* A running CRTC has one register cache and one pending event. */
+	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
+		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
+		    !old->commit || completion_done(&old->commit->flip_done))
+			continue;
+
+		if (nonblock)
+			return -EBUSY;
+
+		/* Input fences can delay programming the previous flip. */
+		ret = wait_for_completion_interruptible(&old->commit->hw_done);
+		if (ret)
+			return ret;
+
+		ret = drm_crtc_commit_wait(old->commit);
+		if (ret)
+			return ret;
+	}
+
+	return drm_atomic_helper_commit(dev, state, nonblock);
+}
+
 static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.atomic_check        = drm_atomic_helper_check,
-	.atomic_commit       = drm_atomic_helper_commit,
+	.atomic_commit       = meson_atomic_commit,
 	.fb_create           = meson_fb_create,
 };
 
+static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+
+	drm_atomic_helper_commit_modeset_disables(dev, state);
+	drm_atomic_helper_commit_modeset_enables(dev, state);
+	drm_atomic_helper_commit_planes(dev, state, DRM_PLANE_COMMIT_ACTIVE_ONLY);
+	drm_atomic_helper_fake_vblank(state);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
 static const struct drm_mode_config_helper_funcs meson_mode_config_helpers = {
-	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
+	.atomic_commit_tail = meson_atomic_commit_tail,
 };
 
 static irqreturn_t meson_irq(int irq, void *arg)
diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
index cdb84d2283f8..f5de3d5c2dfb 100644
--- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
+++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
@@ -204,6 +204,9 @@ static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
 		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
 		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
 	}
+
+	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
+	priv->venc.current_mode = MESON_VENC_MODE_NONE;
 }
 
 static const struct drm_bridge_funcs meson_encoder_cvbs_bridge_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_overlay.c b/drivers/gpu/drm/meson/meson_overlay.c
index bb48cdf846bc..8a13b4ee3332 100644
--- a/drivers/gpu/drm/meson/meson_overlay.c
+++ b/drivers/gpu/drm/meson/meson_overlay.c
@@ -728,10 +728,13 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_overlay *meson_overlay = to_meson_overlay(plane);
 	struct meson_drm *priv = meson_overlay->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.vd1_enabled = false;
+	priv->viu.vd1_commit = false;
 
 	/* Disable VD1 */
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
@@ -742,7 +745,7 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 	} else
 		writel_bits_relaxed(VPP_VD1_POSTBLEND | VPP_VD1_PREBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_plane_helper_funcs meson_overlay_helper_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index ffefe5ee1ecf..a45255e6567d 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -432,6 +432,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
+	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
