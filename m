Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59C8606A320
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 21:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x3IEmfNC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hke9Z7mL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4c9P2yi9AaqDRNpB/5K1WpLyLKs5RhUuimVGK/zFCyI=; b=x3IEmfNCtiqK0XB6iRZyDkUFb6
	klRqvDClpFVh2dJR5Sc58Y8+Z96IGkmFIXqzwe35BnR4E9IlSL4z+8Ydoe3zV1v1M7dIS/19SlaIy
	oajmkmEKgctxUO9uxgXpdi1jWp4DSVE1ao/Kl/jnseuD9lKxdRXUL0ITb+5zQG6Nvq4dHX6YrXkqj
	020+YzU/y6A50ydFEov7S6gIHaVjJ4OJtexUeUbPHHPSt01lTeZvj/D8Im3MM/Pa9P0tOe1hNs8og
	kVbjX4DJgZ+Tq+yMeTVw7YrObcWvC2Z0rj5mLWSB+ZHSCbh73AOfTWvVRs3T5rV4CF0wpnpZIqdu+
	jMRS3NEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9PM-00000005vnz-1YDE;
	Mon, 30 Nov 2026 21:59:36 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Oi-00000005vNL-49WS
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 21:59:01 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so86270695e9.2
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 13:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075935; x=1796680735; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmsCPahnOJhbp+NkdsObOair5So/TI8LF+IQKGvHjTs=;
        b=Hke9Z7mLsrGcI2ap0+u7QbSS42/bGo8RPT15EXBxQsraVasrp8E21MpjINm9vPAFHG
         zngejGOOfhx3jgnUuXnPzPhKvHDWz3XvkKb/aPKbzB6dMt1RZTkJ9JcvyL3AaiK9BA/E
         lfcX4ElLcg6+pS7dxb2YTn8tgVecsF6T24DhDo7Vn5ZI/yWZoeb2NmY/GswuffSjYtPh
         2dmVaKPZenFv7YSOGZmaEia4WGnHEUCceU6OCFteSlRNndGM7Rn3DgKFqXWEoOrrXDLp
         C2DrIydyge2sfKyJVryxoiN9ooFeqgZfNr8oiSSv6pby86RyVckUfk28qrcc4S29oTVq
         hUgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075935; x=1796680735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmsCPahnOJhbp+NkdsObOair5So/TI8LF+IQKGvHjTs=;
        b=iSQ6sMSFWDyxMXFUSKML5hAzb0bVkz9UZuH5BjgjRIY+wu6g1JmW0Yx0Oq2SvjEMqX
         ZHIazONHzLQKJeHu2J7PijejGGUxRAcwVvHuJHJe93CxOrhN5gb7W6O7Aj9t2WpoCMYs
         tTs+xHUP2yHPVYRbX+4QRDna/1hA15jQm723SOxu0VBBbSUCKbekQc7cETC6T+EqYE1k
         jX9zQTjDXD2RRsqkdVSeDmBJ7/cK648vx+52Xkhmssu+/b6ns64QTSNN/4UIIzWHEMpR
         4Hexr8CadlT4dNRZYBjhnpQPiFrCOYrUkWvXzYlrIxGLw3pUoqsIFgEfmxtJ82X2u++H
         Ddbg==
X-Forwarded-Encrypted: i=1; AL+hErH+dxtaGN3w7u7LN0aOMriOxDgTZb3flFdfIXwqNDzX9oIeexoAPkJJsnCB6SDHlF9p7RFg72CjwpaXLQ2I@lists.infradead.org
X-Gm-Message-State: APuU4Z8DdwomzQJocJLnVVsLnJsPlIjRa+3GEQysIfgV8fcgstD0EdkJ
	Lm9psnVI0mrg6KYKEwoY4p9C/fB6A5W0Jj2W8ydv+ravJpyIpY9Kg6G2bQjqqWwxad8=
X-Gm-Gg: AZFdTZebB8Pl61nXuNKJS3L1elfd22EFdkB9izNfPe/A8J6tDEq0d5AVladOhRbTuTb
	aI7Vzh9xPLte4mD2ZQSsmkkDUz8xSd4C7OyNKBIb4Rhwdh/vqE39IwvHo8G3Wt7w9VJiNaZkSJZ
	5pY4pdfwfR+avH9BtA0KVjn3akDPGwLANiet+GM+C8104EIID4iP1OhHTJq/XKSko8P5GowyIJl
	kDmOPt+7XdLRwVrpKeX/BNPP/2g1xue3WQV5vRAFAix/NP0UueD3m6aiKuKhCQmP/QDf0Vv2LQm
	vcJ0g5bhY19UFTKKUUMUOXO2isUHq4CHuRE9jsGqjPRVmENCU96zD5uK4ddbGYACOUvYRnGmuIK
	1qrqgfT7gBcKmj52cJpbu0LWVStAMn1ykrJ9Kx2nPqhSNSFoDnIlOWPllnyRjVrqPrjzJRIC6+t
	aFJ/W04caRAB+fI0dsWmOrspibnVO665uFbbE+jEgFJqD+FT5riERWCAlRbEVqnfLr32aW9bSze
	UDjs+Pfy8puVshI/RWRGHYozt96Ao/QQVd3flFZl5btJ27kBJRn0faYPUjq0i9cFTaJR4UCoZRL
	mWso7DyO/LOPeVkNITK+vYUKSij+f+QU1v72t1v/QmUD1Gjkr1Q=
X-Received: by 2002:a05:600c:840d:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bb88820cedmr729443775e9.22.1796075935184;
        Mon, 30 Nov 2026 13:58:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:54 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:56 +0100
Subject: [PATCH 7/8] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-meson-g12a-osd2-v1-7-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=3481;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CRre4rv454fwp/JOWiHRNtwGSzqFDQRR7KDlnaU/tvg=;
 b=xxPKwx/nai+Z9a3/pG9iEtJzVGEZWZzB8I3s/Gwq3WrqPEwRRDHwhb9VNXYeUkn4+xzMfjHkl
 tT4vL2TJFnZCwz2DjaC05hdt1EWbzZdpVyxmY6wJHMRDIL+Su6R3j1f
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135858_940528_C3E838B3 
X-CRM114-Status: GOOD (  12.38  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 10 ++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 55edb8e2e1af..b2181151acd6 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -170,13 +170,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -241,9 +244,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = true;
 	priv->viu.vd1_commit = true;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
@@ -335,6 +341,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -395,6 +403,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index dca295841728..1af65299497f 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -415,6 +415,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_plane *meson_plane = to_meson_plane(plane);
 	struct meson_drm *priv = meson_plane->priv;
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	meson_plane->enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
@@ -428,9 +434,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	else
 		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
-	meson_plane->enabled = false;
-	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
