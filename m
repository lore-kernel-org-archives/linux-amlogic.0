Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA9B606A6A2
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iU7LsUT3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RPgO25lJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xlofFF7wJVFQgDwljz7qkeh551nhVcw+SUsnm4klz5I=; b=iU7LsUT3Z8JliD2Gpdb9Yt9D4x
	uzHZoOKE58A2ZS4DOsHwquTFP4wxyjvC21OtCyaVDh9MPhsiJeT0+8EWa4lwtKjSiiR7WoYje8EGZ
	gUYCqGXp8vbD5QMzNHtSX7q8S2hszWIfWTwdicH07/DDOvphTuhj4ahQjuyfCOvfQ3pOaMR7T3wqL
	OUTcYt0pFyP16TFmKfOwxzyWq3bnErg+krmMH7Mo7IW/GPAQ7c2BwLWrKB4oewaWSWIsQXqaM3EKw
	Zdsk9Dw4PKcluZKzc6YRQD5AXJ4x3/KlTFUHfRr4ARUnwYCE7Zn7rOzL2atMLa/Sc5fd1j8mTyf8z
	rZu3qm0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68C-0000000BQYk-3iWH;
	Tue, 22 Dec 2026 20:06:44 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg689-0000000BQV6-44Iz
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:43 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ee4098b973so728157f8f.2
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 12:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970000; x=1798574800; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO5ZRPXuyU33zmeWLtMVuyxNaHzwMgnwEUdhumsVepw=;
        b=RPgO25lJApcJW4X0MHLcqE/2J1bdMmiarzih4Pg7OghxZVnMOMdPQGz0bD0u4xE4c+
         vxlb/yHGZg5960NB52HG1Ok/OV3WZZEMgiicMlxWQLScvStsyyBVV9aRPnI0MZsr+Bwi
         bHhAJYcd+QSeyAQ8JYHI5+ytJNDS/rkiy0oyE4iQeIPps0z2ELJWvHGyywMoCSwEr+2V
         iGME3vKiQB/yqDv21rAa54S3Ih0/wt9AcfyicR1tsTWM/D6hf0wVJ37YQp2IWbhFuUP4
         78LCacebMjni9RAARYV8SdGTEINwB6yy4zlV6yDZymre+nVQgJHMdkcJfSh4F7EWtjjU
         nHcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970000; x=1798574800;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XO5ZRPXuyU33zmeWLtMVuyxNaHzwMgnwEUdhumsVepw=;
        b=vGEnslzwNdZTcDvJoY5ADMMYzkxI7ZHssU/8oRb75mdazuZUHRhJVG8sNG32TbPZC/
         RsdfbffVNrEO/eYGlZO2qKLmctF1nr1QHk+SRMIMfbf4nkQ/DikDtsBw6Y71IGFR/FjO
         ZnlJIaD8f1ruvSeOPP6W5BuPcQtZFGx1sXugzWhwQ/YPjY2udVTCk80/GtoQab29imut
         SkQE94q3py6wTzB2VHhlnimQDwkjXh6jSS166aSWG60wI0easiemWKkzxsJxB+pZ7qdm
         syXcHcxguRsfK+xw1j7LcWXFvbqu/sIJ1rtfZg8K1eiqTmFg4UtBOIGR8wp+Z0QrF5PD
         Gcpw==
X-Forwarded-Encrypted: i=1; AL+hErGUri4BG1Zmyt3HJdOFMqssRNn0sXpAmJxsGyh6bD/WNaG49HuXa7yJH3eXjQX7OY8hGDwOZ7OYN9qIQ5vF@lists.infradead.org
X-Gm-Message-State: AB4q+uGnePCDnG0syEWdL69YSG+k7qFUCmFWTPbi3c6DSEloc2sHohRb
	cLcu5A7+PS0Ztg8JRO/7z6t5H01mK22DINAsnzgAFtHuk05RKsiY4j0QQKEQJv/2J9U=
X-Gm-Gg: AZFdTZe4Tf5Zz4apn/LK5vE4cc3Ks4mDgFeX3D7+M0/dJCDv/Mc7AAc0ECdtxcLHrR8
	lGfwDg7SB285zxganSOdHIHP8E1NuxixEEujwyZu+aGrzji1OcqwZg74C1pElLpwVl2Ikph/KHu
	V27W94e+axQv195KnmY0FpqQ+Li2Ma1wdUBImJTwont1vAuuB7L/vN3ONxpGgdpY4B37IUxPVCF
	spg5fQexnLSAIMYcE0qVzMFGhLYJzlcCevA1mOhEBcZeYtOEMND0yTotxTsjEEeoy08+vV6xksl
	+b22103ECvgBQE2zbk3PbAlpJtanON+LPgfhgNQS84dv0W3aPp5aA4hsYn/euhmiBMQOJlrVHt4
	7d3f4RXijGjGfuUdpiVe7sOAUQWntlyvDJyf0iL8ak04m7tGBy/YAIpKz0l5d7eSfKjdWZE8lg1
	fo3o12BfjkOGOpVNL1MrXMrRMBZOmD0MsPANZxH8GbG/wVUQUBlpWosjDT7UxIdMWRnfS89ecal
	e6tN/BnukO/C0u92gIiH6DbD6EiwxOzy11l1iF2MPkLk1GJ64tvd9l1nJMWdwVIV1Np2gFwowM3
	WY1nmpIlavGVgdNF0DQPFWkbU36px6B0WUZr4OpHcHoW/i+fNG8GMk8vnJ7PdWAImlLqAGS+
X-Received: by 2002:a05:6000:2584:b0:4f0:e9f:901b with SMTP id ffacd0b85a97d-4f00e9f9094mr5490644f8f.55.1797970000021;
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:39 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:46 +0100
Subject: [PATCH 2/8] drm/meson: restore planes after an HDMI HDR metadata
 change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-meson-flip-fixes-v1-2-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=7455;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=WH5LBREUc9eOgN8mAhqX9qoPU51vNx6zCcwOqK8JdlA=;
 b=ciQP60e8ahAMZuBqA3yPKa8alYcrAY0nvchJCoLC4V1cLxTuR4eb9tWAXg8b6hVcKh53M24Cw
 0/82UwsYXhKCW6toQW2y8+BqkOgXNqgQ9789JNvIuX16GZNBB+irVYH
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120642_059498_186514D6 
X-CRM114-Status: GOOD (  16.10  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changing HDR_OUTPUT_METADATA alone turns off OSD2 on VIM3. The HDMI
bridge requests a modeset after the helpers have collected the planes.
On SoCs before G12A, disabling the CRTC also clears the OSD1 and VD1
postblend bits.

On GXL and GXM, move the OSD1 reset to flush so it also runs when
a modeset restores OSD1 without a plane update.

Replay unchanged planes at the first vsync. After a flip timeout,
drm_atomic_helper_commit_cleanup_done() removes the commit from the
CRTC list but the planes can still reference it. Adding them to the
modeset would make a nonblocking commit fail with -EBUSY or a blocking
one wait for the same flip again for each plane.

Fixes: 0af5e0b41110 ("drm/meson: encoder_hdmi: switch to bridge DRM_BRIDGE_ATTACH_NO_CONNECTOR")
Fixes: 1fc19b058007 ("drm/meson: add a linear RGB overlay on G12A OSD2")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 81 ++++++++++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.c | 11 -----
 2 files changed, 57 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index ad25a2d0cf83..7756bd0c1a02 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -146,6 +146,20 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
 	drm_crtc_vblank_on(crtc);
 }
 
+static void meson_crtc_disable_osd(struct meson_drm *priv, unsigned int index)
+{
+	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
+
+	writel_bits_relaxed(OSD_ENABLE | OSD_BLK0_ENABLE, 0,
+			    priv->io_base + _REG(ctrl_stat));
+	if (index) {
+		writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK, 0,
+				    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
+		writel_bits_relaxed(VIU_OSD_BLEND_DIN_EN(8), 0,
+				    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
+	}
+}
+
 static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 {
 	struct meson_osd_state *osd = &priv->viu.osd[index];
@@ -156,14 +170,7 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	unsigned int i;
 
 	if (!osd->enabled) {
-		writel_bits_relaxed(OSD_ENABLE | OSD_BLK0_ENABLE, 0,
-				    priv->io_base + _REG(ctrl_stat));
-		if (index) {
-			writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK, 0,
-					    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
-			writel_bits_relaxed(VIU_OSD_BLEND_DIN_EN(8), 0,
-					    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
-		}
+		meson_crtc_disable_osd(priv, index);
 		return;
 	}
 
@@ -228,6 +235,34 @@ static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 	meson_crtc->event = NULL;
 }
 
+static void meson_crtc_reset_planes(struct drm_crtc *crtc, struct drm_atomic_commit *state)
+{
+	struct meson_drm *priv = to_meson_crtc(crtc)->priv;
+	bool active = crtc->state->active;
+	bool osd1, osd2, vd1;
+
+	/*
+	 * The HDMI bridge can request a modeset for HDR metadata alone.
+	 * Planes outside this commit won't get an atomic_update().
+	 */
+	osd1 = active && priv->viu.osd[0].enabled &&
+		!drm_atomic_get_new_plane_state(state, priv->primary_plane);
+	osd2 = active && priv->osd2_plane && priv->viu.osd[1].enabled &&
+		!drm_atomic_get_new_plane_state(state, priv->osd2_plane);
+	vd1 = active && priv->viu.vd1_enabled &&
+	       !drm_atomic_get_new_plane_state(state, priv->overlay_plane);
+
+	priv->viu.osd[0].enabled = osd1;
+	priv->viu.osd[0].commit = false;
+	if (priv->osd2_plane) {
+		meson_crtc_disable_osd(priv, 1);
+		priv->viu.osd[1].enabled = osd2;
+		priv->viu.osd[1].commit = false;
+	}
+	priv->viu.vd1_enabled = vd1;
+	priv->viu.vd1_commit = false;
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -240,14 +275,7 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	drm_crtc_vblank_off(crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].enabled = false;
-	priv->viu.osd[0].commit = false;
-	priv->viu.osd[1].enabled = false;
-	priv->viu.osd[1].commit = false;
-	meson_crtc_flush_osd(priv, 1);
-
-	priv->viu.vd1_enabled = false;
-	priv->viu.vd1_commit = false;
+	meson_crtc_reset_planes(crtc, state);
 	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
@@ -272,13 +300,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	drm_crtc_vblank_off(crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].enabled = false;
-	priv->viu.osd[0].commit = false;
-	priv->viu.osd[1].enabled = false;
-	priv->viu.osd[1].commit = false;
-
-	priv->viu.vd1_enabled = false;
-	priv->viu.vd1_commit = false;
+	meson_crtc_reset_planes(crtc, state);
 
 	/* Disable VPP Postblend */
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
@@ -301,15 +323,26 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	struct drm_crtc_state *old = drm_atomic_get_old_crtc_state(state, crtc);
 	unsigned long flags;
 
 	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
+	/* A modeset may restore OSD1 without a plane update. */
+	if (priv->viu.osd[0].enabled &&
+	    (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
+	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL)) &&
+	    (drm_atomic_crtc_needs_modeset(crtc->state) ||
+	     !(old->plane_mask & drm_plane_mask(priv->primary_plane))))
+		meson_viu_osd1_reset(priv);
+
 	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
 	if (priv->osd2_plane &&
-	    drm_atomic_get_new_plane_state(state, priv->osd2_plane))
+	    (drm_atomic_get_new_plane_state(state, priv->osd2_plane) ||
+	     (crtc->state->mode_changed && priv->viu.osd[1].enabled)))
 		priv->viu.osd[1].commit = true;
 	priv->viu.vd1_commit = priv->viu.vd1_enabled;
 	if (crtc->state->event) {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index e9f3ff3755fb..a99aca2fff2a 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -69,7 +69,6 @@ struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
 	unsigned int index;
-	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
 
@@ -444,15 +443,6 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				meson_g12a_afbcd_line_stride(priv);
 	}
 
-	if (!index && !meson_plane->enabled) {
-		/* Reset OSD1 before enabling it on GXL+ SoCs */
-		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
-		    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
-			meson_viu_osd1_reset(priv);
-
-		meson_plane->enabled = true;
-	}
-
 	osd->enabled = true;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
@@ -466,7 +456,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	unsigned long flags;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
 	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
