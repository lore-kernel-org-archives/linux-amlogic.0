Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D62606D6FA
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QHU+LbMQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=h26cCYtp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gIU1NA5F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kmjSFed4ba5aMdZh7LU91KkTvANJZsVtGTQOawXqgks=; b=QHU+LbMQMmKPkskVf1dX6CDl8N
	QRTTl6FD2BcpOGS81XGqocewhe2fZl3ogcq2G5fB/9ENh6WMwmvkwRp3LgI5TXz6Z3rqKPTLfDTro
	KoP0/i0niQ8o5R28pNkSoBqLSh+kzLfXvFU8hqfmxrD552aTiZuLGgDk9V+iO65mwkDjf8Q8CSQU3
	y/gQfB0HUeK4BlbSevRg7rOfFRQHiRHIkz/Lnlsg7krM70lgNLm8S5JllUJrOXi3Os+syvXUTLrsM
	v6y9hSNpLUJbUrnWmslqjFKucPB46UtlR+zL+asknPsPSBs7hXGiittagXU82yjxvWAzwD7MSGpNh
	huqCnUcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJt-00000006Opp-3zyL;
	Mon, 07 Dec 2026 16:12:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJm-00000006Oct-40Bw
	for linux-amlogic@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:11:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=nSIms/wz/gF0Vgvj+zYTkbzXytgrL4VXsAzlzp+gj1w=; b=h26cCYtpPdYdDmMgAxTuApjT/k
	Eig+3Ns2o6c/csvDyL5Z6/IiySQdZWS/ZOdbGvMzqBimZIlu2VHRkd6rRoGvS4IZgWef5O+I5p2Gq
	xRSD+kIFZ1hkJJDU5ASBMgEixVI/I0FO0wj6dHdLG3Lawp99xR/p8mm/Heeir6NJJj9XgFc4jxnaJ
	bMvB46ylXc4lIrh0XmlOVW0KsznqCACzadYZsys4Dl1JiDf1RKM06QKvsE7PaNURxEruqCDKryxXu
	iYgKRhktNigcF664J39L5K4hIUncWHs+qqV7mE3K/UgAFp0pZudXd70GFjZnNkcvlKYv7v3BpeYa1
	pK3XlTyA==;
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJh-0000000GadO-3Zsp
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:57 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27862975e9.0
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659911; x=1797264711; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSIms/wz/gF0Vgvj+zYTkbzXytgrL4VXsAzlzp+gj1w=;
        b=gIU1NA5F227nGXN5tIZQyhKZhhDt7vDXb1Zl847D8DnVefNtqNV2mCICGJKP9RKbeI
         KV6SKQA9Al15B5G4a2Kz5o2+f5AO6/+++2BbvpzDhkY2AgD2ubFKYm9ITt1O/tCmJcmI
         uMnot/rfPpERgijcaiVcC/vXa2ARNp8CC1ybiiApcBbqqTyMCdQkm8bApGn2fCFxJlDL
         XXTTR3W0Mxin7QrTRE8BwxOZyPkIAFKg0q+8ALsberP7G8mL9xVXBdd5+IEmATBQjd+K
         lw4DO1V2+RrVd6GMFiVCXMY9lepzUBfeNan63UgrVZL85FzTBzWEtn2B8aZNk9ejVSI8
         Nt5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659911; x=1797264711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSIms/wz/gF0Vgvj+zYTkbzXytgrL4VXsAzlzp+gj1w=;
        b=qnUHd2T9sWnKdm7ClAQ72peRPLFJKjiVFtF9zRpMc/wxGm+QKS09bMc6OS6YLqoJZy
         lX/T9kVRrhSqsvoYEUL5B38CouIsVwFEQJ5BkS2rTqx/Woc0EqhnBkOD4Mzf9UWupq9k
         1epinacROGuo1AWX8eqA6scjGhRZp6xMyhT2ToDVWz4DPXcw/ceQSMRQY5U44Nu1nZs8
         wvVpavaj8hjoz11WFqR8uh1xOeZKiOLV70JsEj2zx//ROK2mXecNyThgRdK8Cl7PIxnu
         AkZPw8DaFF8iReWIUvqQFiX8fMt2efbqpgmlSoqJumUun/1vMZ1tnRDHWTFARAb+enFl
         U9kA==
X-Forwarded-Encrypted: i=1; AL+hErEEqUfoeqprsCkky7z8UfXmwKFlZd03elHYcAa4sMvnNa2lMINJzjpmCal7T1ngGTdNjrX7acZnj40a/XMg@lists.infradead.org
X-Gm-Message-State: APuU4Z/nV4FKy0mCGIR4Apc6u1kg3JBUqN9YrI/SFPPjma4pqqw/+aL3
	zY6J49As5zvo2Gt3Q4XQwYGtfPuP+fXpSmKqI5+8ncUAdKUEGVrZfxfD/G/rgkUZFy0=
X-Gm-Gg: AZFdTZcty5JYS4GdjLbsj0Xb3J7AW2ONs6V3EeywfnBa7FOZJQGFpCEpwK0c5/jIC/c
	njV/mWeEGITsrsHLoRkJ/AhWO7wZ2e02IcxXCVgD/4d+axTLfgQ0wtV6XhUhDgWLf3VuFwS8c6r
	iPfS+GBcBtwdE+CV938BCvKDYpwKtTqr+MELeStzsI9EmQnUShYI9piAcxzwleRP/44+Y8Q366s
	4ziFuTW9RKY1ve9q08jRvfmWi2uO4aWHZJB2A5p//NnUWnv8CC/6NnqbP5kn1mXeXytuDm3qf/e
	sQTwLlKENFH/Drz8Rml2uWp6Ybv3yNyDKSRkCUssN9p3qkTu05OzZtwCF03I423Q2kmJ7xRCUOd
	6C4V+kIn+6Ryh2QVDCYPyidpC/NHos/ESThD2OO4GU3ornH4ubWhkhGJl8S564/DPvqZNSgxsu3
	uk2UBdCn1DlabJx1wfSfUJ+AXZxVtExqbqIYQVOnSaH7n1Mh0zNSh5rOCJhZ1Oqup7bvDq5X+V5
	rB0Bx+9avbDBkKRgBXbFC92udleZb9Aov1I8RG4xWBj3kQBqwtHi2u6NO9T+G6kWTqkr8nPMqv1
	M8m/uG+IKsd+IlE1vUaUdr0+30aZmxYaBlUeTUxGW3u+ZOJd1eY=
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr230448745e9.17.1796659910867;
        Mon, 07 Dec 2026 08:11:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:50 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:50 +0100
Subject: [PATCH v5 06/11] drm/meson: select RGB plane registers by OSD
 index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-6-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=6791;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=lyHiCctbn5uGj1lHA/bIr/Fi4IrIxYPQwpqIz5SvLZA=;
 b=WK2hGo/VUlYXLKy2yQ+hJXOBOZsd4tUUubGI5AJ/vWHR/WTbXsjSBHWi+bpyo7K5KIA2XgUGR
 83nWKwyBnWACnLiXNaF3mLNecKLUPTHgubLXzURr8bn6Qkuli7iUbiv
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161154_717459_E2707699 
X-CRM114-Status: GOOD (  18.56  )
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

Pass the OSD index through plane creation and use it to select the scanout
cache, canvas and control registers. Move the common register writes to
meson_crtc_flush_osd() so OSD2 can reuse them.

Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
hardware programming order.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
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
index 583bc2523bf0..9a766993c201 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -379,7 +379,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 			goto exit_afbcd;
 	}
 
-	ret = meson_plane_create(priv);
+	ret = meson_plane_create(priv, 0);
 	if (ret)
 		goto exit_afbcd;
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 224b8936135a..85490a03d707 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -67,6 +67,7 @@
 struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
+	unsigned int index;
 	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
@@ -269,11 +270,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -297,12 +298,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -443,7 +442,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -556,7 +555,14 @@ static const uint64_t format_modifiers_default[] = {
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
@@ -569,6 +575,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -590,7 +597,7 @@ int meson_plane_create(struct meson_drm *priv)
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
