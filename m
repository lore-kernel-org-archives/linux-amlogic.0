Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0868B606A32C
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zkdb5lmO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eLbM9n0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BcJkgGA3zVG18pMQiKq9JsXgSx3WXOPr8muwF7EKSsY=; b=Zkdb5lmOLCKlkX99/pZsOEsXUP
	25xWjirArTde6RXFwXx+G6MTyLoOsexLGpniNk/N1w2QBl7KyY86p8RWk5A5dJ8+B7mp6ct82SmKs
	WOMnzxGNSmjkVU2VwBkNApmqdr+Ol6g3FGviDiECjG1FNFwzTVLjTt7TPH7wX3jf+KQGLmXvWNmzY
	WPIqbD79sHKOTBePqeOAKoJ3rvCHflYXTxpiG0ivCBpUWR767kM1RDIlp7PETN0Mc3pX3acb12IzN
	ZJnf+EbPJv24zKK3L075RnO1p/dwpqmorHopInn589x9Drn7nW8BLE7AoezcZGAqxqkVwLHiyXm4L
	3qnivekw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOOK-0000000H3SL-0rlj;
	Fri, 04 Dec 2026 08:11:40 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONq-0000000H3Ar-0gL0
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:14 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb606491faso1744815e9.3
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371868; x=1796976668; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8eYUNmr9iU/trGAIXJ06oV0LxgqJZRqzs09IhGoS10=;
        b=eLbM9n0asOAXnxJHwLVvCM1zc9eZ6WaQahH+pY43XIrDyKmHbGsjvy/UJ0bnUarh9B
         AcGFIg06Kd+xooHpWt5lOWGmAo3eFyWIRvfBOr/1CT2dl5GKShhgz+7MT1Fdj47v8ZdB
         OSBNNCGgFdUgmpgW9/lub6VW2q0N7tQOiOEwJ6b2a8Ld2CsPTaX7q/WFHaIDlYW+G2zu
         RiZXgAgvA6ZVHdQmDXPDH2V/j/0RN0xgWO3EACNtObZqPIEMb0VeSdK2fi+evbZ6tiHj
         xZ+BWVYl3yrVR5yBWmn5ZTWIJvAr5N3kn5qt0KvIWiGOrms5GFTHxJIZyRH6GLTV0bHH
         v/KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371868; x=1796976668;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a8eYUNmr9iU/trGAIXJ06oV0LxgqJZRqzs09IhGoS10=;
        b=QLnFZF79SrvT+oh/KFAO4omSbi52ID834aMznZ5tz0zB0GXdKlL54g/eWwUV5wjHde
         o3CYimofGu6q+xKeJPSYrTVB3Pi8VB8Ce2wWKplE0wbCtdYE3GhFuE8qjo0vLILwh0lh
         HWSI69JAcPQN5ivvl0Nk+TsTS3SojBXGU7Bmn0RDKLHQNcbSGmK1cfNxErqj8FfQNbjP
         C+4KcjuwMFbW70Lcy6oaMOgU+V+od+CXY2igL1PPrhRYNOG+vWD0AXhUv1oaUVGJC1iE
         85zpYG7ol0hIKGf7Ck24BmR+93Ek2rq51zDc4p6N7cMfdnTmc38TNy9jE54GbyBCTEKb
         W4qw==
X-Forwarded-Encrypted: i=1; AL+hErHqw3UHaU0teJCTxD2ChSo+RQrwBLRUDwmzi3MRK8rF5XgSo/t9Ghmltwb69Vnmd6lQwFGWbYbQWpEL73sw@lists.infradead.org
X-Gm-Message-State: APuU4Z+A9YhKQamTtxhUaco+geIef/50IAkJUCEQuuBvTFq2AmoW/MrO
	BjSr4mkZ6nG30pKSoUhxakCC+hNBZWhVKaR708ORJVJthXdhB6kk5x76oN1zqfB+w9M=
X-Gm-Gg: AZFdTZdyNO6or4rlYmJ6zYKttWkzL3p7o+ytPciAtnCMRbS8T+fboQH8NORZRhrJYtH
	b2dgidI5XdGSz742MmhvT0X2aO4hMNW3/kt0uwLIhQnrU+6mrD1S8q+D+LGkVx8DBtuCk3Xyb/j
	RrNczwlzi+fYdfZmbAVt7pep8mw95zbETX08y9pJhmbUkMoq/yYo99v6y7M8QUh9wEYO5qM5rAR
	yfIRsLrMUccj+DbMs/8PYT4LehU+PfVvY8V1x5hL9OPlH8+uRhzxzCcPXmExktc5wA5BUpVeKt3
	7eCJGNW9ydtcB3VnKbNfcRmUS/YINcVXaZmkmo3JMPuvUHV6fBd68Ph2EnOn9oMlD2MB3xu3t3r
	5bqMtABS3Rpf0a+WgLHVyePwDL0IowBcj7i4FnUo0rwyBoNpACJRnujXBuvbVw55dIpouOzGk76
	uoFzka24Hf8T+Y3z9arcd7wKEDWgtrj7GeceUERA3Kz9DpzgcM9FlGY+w8do7AwOS7zrj7q5hpL
	AOYMMN2jbH6Ci0LbUTyPshfxUPUgzbZ/VxOyIUi+EvF4pFv4QKnzPqhAtKZgq1Fw9T58xukxT3Z
	L7BbVLpBrlSBubVqJSMrHFjJpGG0UGnxoKXAOxhPvBHpaKh7Tug=
X-Received: by 2002:a05:600c:828e:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bbeb8ede8dmr20737355e9.28.1796371868253;
        Fri, 04 Dec 2026 00:11:08 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:06 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:07 +0100
Subject: [PATCH v4 6/9] drm/meson: select RGB plane registers by OSD index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-meson-g12a-osd2-v4-6-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=6734;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=XJlZ/5J4LSL2xVKajm3pxoC+tAoWD0jeXLMjiusjCxw=;
 b=WVd82DL1UnD6BMAnpwTIT1QcjbLpLwpzStaq4V/V2+O/CmOvf2A8xuTLVBnRT5MzAw5mVZu5G
 sPFTiHk9ybqCSvRIcMCAMBzE0z1xvHjglFHdamod+xEeIzRkUnCrPtz
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001112_033981_A3CBBA53 
X-CRM114-Status: GOOD (  17.98  )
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

Pass the OSD index through plane creation and use it to select the scanout
cache, canvas and control registers. Move the common register writes to
meson_crtc_flush_osd() so OSD2 can reuse them.

Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
hardware programming order.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 33 +++++++++++++++++++--------------
 drivers/gpu/drm/meson/meson_drv.c   |  2 +-
 drivers/gpu/drm/meson/meson_plane.c | 25 ++++++++++++++++---------
 drivers/gpu/drm/meson/meson_plane.h |  2 +-
 4 files changed, 37 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 27a10508c56e..71efaa58c183 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -145,6 +145,24 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
 	drm_crtc_vblank_on(crtc);
 }
 
+static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
+{
+	struct meson_osd_state *osd = &priv->viu.osd[index];
+	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
+	u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
+	u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
+	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
+	unsigned int i;
+
+	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
+	writel_relaxed(osd->ctrl_stat2, priv->io_base + _REG(ctrl_stat2));
+	for (i = 0; i < 4; i++)
+		writel_relaxed(osd->blk0_cfg[i],
+			       priv->io_base + _REG(blk0_cfg + i));
+
+	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -317,20 +335,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
-		writel_relaxed(priv->viu.osd[0].ctrl_stat,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
-		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
+		meson_crtc_flush_osd(priv, 0);
 
 		if (priv->viu.osd1_afbcd) {
 			if (meson_crtc->enable_osd1_afbc)
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 4158f2b33ed6..8b5ad1598457 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 			goto exit_afbcd;
 	}
 
-	ret = meson_plane_create(priv);
+	ret = meson_plane_create(priv, 0);
 	if (ret)
 		goto exit_afbcd;
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 466be9b2d169..7e8b87382fff 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -66,6 +66,7 @@
 struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
+	unsigned int index;
 	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
@@ -268,11 +269,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 									   plane);
 	struct drm_rect dest = drm_plane_state_dest(new_state);
 	struct meson_drm *priv = meson_plane->priv;
-	struct meson_osd_state *osd = &priv->viu.osd[0];
 	struct drm_framebuffer *fb = new_state->fb;
 	struct drm_gem_dma_object *gem;
 	unsigned long flags;
-	u8 canvas_id_osd1;
+	unsigned int index = meson_plane->index;
+	struct meson_osd_state *osd = &priv->viu.osd[index];
 
 	/*
 	 * Update Coordinates
@@ -296,12 +297,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				   OSD_BLK0_ENABLE;
 
 	osd->ctrl_stat2 = readl(priv->io_base +
-					  _REG(VIU_OSD1_CTRL_STAT2));
-
-	canvas_id_osd1 = priv->canvas_id_osd[0];
+					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
 
 	/* Set up BLK0 to point to the right canvas */
-	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
+	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
 
 	if (priv->viu.osd1_afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
@@ -441,7 +440,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -554,7 +553,14 @@ static const uint64_t format_modifiers_default[] = {
 	DRM_FORMAT_MOD_INVALID,
 };
 
-int meson_plane_create(struct meson_drm *priv)
+/**
+ * meson_plane_create - Register an RGB plane
+ * @priv: Meson DRM device
+ * @index: Zero-based OSD index
+ *
+ * Return: 0 on success or a negative error code.
+ */
+int meson_plane_create(struct meson_drm *priv, unsigned int index)
 {
 	struct meson_plane *meson_plane;
 	struct drm_plane *plane;
@@ -567,6 +573,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -588,7 +595,7 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
 	if (ret) {
 		drm_plane_cleanup(plane);
 		return ret;
diff --git a/drivers/gpu/drm/meson/meson_plane.h b/drivers/gpu/drm/meson/meson_plane.h
index 1460e182cd22..6e891d54bb63 100644
--- a/drivers/gpu/drm/meson/meson_plane.h
+++ b/drivers/gpu/drm/meson/meson_plane.h
@@ -13,6 +13,6 @@
 
 #include "meson_drv.h"
 
-int meson_plane_create(struct meson_drm *priv);
+int meson_plane_create(struct meson_drm *priv, unsigned int index);
 
 #endif /* __MESON_PLANE_H */

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
