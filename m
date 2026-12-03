Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A30606A69D
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CzDl+uAJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gUwc5+h4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ksb5cpCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UAKv35qdXuAGTz63wxg9+Zbz0VKEE3avcsCtyUsPlMo=; b=CzDl+uAJthG1wPBXwUN49pDvxB
	hgLTZdEkZYco4LxmFbGhxmwnsU5aGJYTWxfftsPtePWpywYM3cwecmr6iffRV/gJ1wMF8LwB/SnGa
	Lkz0lUUm+GyvD4YOMS9U9WGCe60FLii18lciVmrjt7Tu1Vz5jqRKzXwjQHhW8nkDJMR4OGvVpo2Yl
	q4El5e3UYkfrI+pB9lNSEzni6Ehm6Qi9jCz1C/mqbO40YMrF+xPJXSJUlQZd0q9m8XxHCgJIKmRw6
	26CPEvg2wfly0M2L/L9k3Thg9FVur7mN9ZsfLpaqXkCx5/AKScH3lmdu7xzY4vmi4ykSPmrmB0o9c
	dK05m3Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNv-0000000FltV-1bdx;
	Thu, 03 Dec 2026 19:22:29 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNj-0000000FlbW-19mK
	for linux-amlogic@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=7AckibczxpKy0D+WbjunK5izjBxvJwrNXDbI24xlgrs=; b=gUwc5+h4HBWpNOtj2dCFFexDH2
	i8MnE0My1YjfHAPf6njnT+1aDDCuCne7Y+mNMGaOLcllngXEzl6omsCbAkKd6NUBx3Wp645J8iRET
	jgc9rHLiPQEQwBSOJah3siUGEi0TkpvLQ2pYVmgQWj1AbPWLfO75fRnmv3x7VytaO+9WZAIClv0qF
	REFXktmfuIJKawHj58l8yoKXjUNRWVGiOflpqw/6dwnKG2EPU/12BdDue+T5gkcWVRCm0dFcNorHN
	JtRbhazUNDzQMREeiYwfSo3osHhOklkcuNZXxo4JUkIK3HYrbSs7zcUerGRoJynCNtYmcLoUWBxHE
	vqfRa8Yw==;
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNc-0000000Dbhm-0xzC
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:12 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a358881793so128816f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325726; x=1796930526; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AckibczxpKy0D+WbjunK5izjBxvJwrNXDbI24xlgrs=;
        b=ksb5cpCg7F3opQKwW+t3+/r1eg24pHQEdyVH9pgbS0xPf8wPMwZ3MJrGOE2uLO/+rv
         vw750VpCrrtcrmhdh52VR+7/Rtwx54yFyxTRenN0qeY9MIOSjUKg2yauyALdXzEj2J2c
         aFF12vitfX12rgGxwzA89oO2317yt8zPWJKsXePKtwuXlJO9fLjaSbrg1DgmCxmzL4fa
         0UFJ2l85nCjkIXys3S9Oq7rRwqJH2oPShY4+Jw/Kztu5FaOdtUi4UprHu3ooggKVwQBs
         +HO+W1adjD3merRczg5omEjKFzWdhDrwkeyFzzIdzoa1pwr9ToO0Iy/qtreEZ/P4VjTJ
         QDkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325726; x=1796930526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AckibczxpKy0D+WbjunK5izjBxvJwrNXDbI24xlgrs=;
        b=r/EC4u471WoA0WzqZgZFMwMB/eFwIfAiRyvoWbLMGeLpmFFTfmT30I7dxaU9bVieQl
         U0ztmXLiHOmepTA66pH1xTS/5weSckiVAh/jRYpcJAPsELmAVBJTiZ24WegITuL62Rpu
         Dw+vgcsDOamu0kqd95W9pdS2k50rZg32X+qOtmmZCcF1M1DriYGpMQR+UEDjdrKPxjOq
         YsEr1TEodkvtXaIQGjOfFnTGgmE5S2IMLR3RzRDuTuRRIp4zQ5S7kSpMpyZ/iqXc+y2q
         6NIiV9MSM+yf848kVCElHiIJRuwesFh66z0CDYuCO83GBUrNieSTu0LV/rbA3xHXBQz8
         LB7g==
X-Forwarded-Encrypted: i=1; AL+hErHJhX6khDDc2KB76OXvItVxzZtZ+ej5CXWOyXGavL4CGrQ1YIXWd0W2WBw6Hi0KgCCZ3v5jDqOcECrmyPvm@lists.infradead.org
X-Gm-Message-State: APuU4Z+vbOVpbdNX2NrmXHrUt4GddkCwid/Xv3pZgWJNFGRohIxSVQJ/
	Qk0D6Y+afsv+eFsAd3tntyDwNOcqgVlbil4N3JS5s+Vjb2Hz9ff7zE0IlHfdrUvtMkE=
X-Gm-Gg: AZFdTZdmHmQBDWFQdQzDa51B1SZvKEy/Dl28rmTzzZv7sI4Hu1MGL3BpC04C/Vwioqx
	Nn15wRjM99QNLXFIr6jnROMQXTjrchvfnJtOv7QLTpw+PqFdD4Mjt1ubKCEzS6lmS8Ip+5PosGy
	yjg783lCiMPIYWj8TGLPhRVtjjSZlDBUmz1SMxT0VwEVG5frENnRv1EmnksP7BgQLaG0vy3U8gF
	QFZ6Hc67YCX+4b9mrX/a2tgTmhu/fuvJTZB/mln+E1ljDR4asKhQMjjEN2WhY0OF/zj7D6+ozD0
	v4zea3qXEknV2dHpcOZAkxOtyhdjniJlMpbuWkSjC9QZlpBHUoTyivP1v8ejy1bQLp/fzNzpT6T
	vwHIk55KxUYfOTgxvwVHgtHCqD01PSBKMPR05NyNxy/Iy5mkhxUs35ubsbXZw/uiGRwkVEHqNiG
	OU8BgoGbuDnuktQo9VjRDFEFsVgsgYL0IIXMUeWLMHVVAcAXaRAWU4O+ZFQ9t+pFxvH4v53vUUG
	FvNI6t61euBrGaHNYmBxca6DBCtC+/rdCH2fdeiAHjecyRakKJXA6COcgSbth3ZJ2ziyrP4gQZQ
	q952lLrMaH5o4H/F+24UyWlanfWcfXHXWo/Aejv1Y9jGw1Y+z+E=
X-Received: by 2002:a05:6000:470c:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4abb759dd4dmr83365570f8f.48.1796325726527;
        Thu, 03 Dec 2026 11:22:06 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:06 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:52 +0100
Subject: [PATCH v2 6/9] drm/meson: select RGB plane registers by OSD index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v2-6-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=6734;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=2Ihmez7Hpuf1HrDIUCbIdoWHAaY8HlHrCSljAiIzqaY=;
 b=3lyLw60PlzZpu1AFMJXY7eOj3RkDJVmSCUGrzxg3HOJMQSQZ/j1uCgeERHf4Rxy+SGTHLJ9Ux
 72bHC9B9qJzBmfz4oht9ORJkEU6F4ydcgOgAOB0A5uHyKCCUjnrftdv
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192209_632873_E45E7BEA 
X-CRM114-Status: GOOD (  18.92  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 94d100d8963c..1a3215bf239c 100644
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
index 1c65aedd3926..4d8580263d36 100644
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
@@ -251,11 +252,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -279,12 +280,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -429,7 +428,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -542,7 +541,14 @@ static const uint64_t format_modifiers_default[] = {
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
@@ -554,6 +560,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -575,7 +582,7 @@ int meson_plane_create(struct meson_drm *priv)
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
