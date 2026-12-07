Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A93606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BrePpKla;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nQv1g8TW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=abqu3/5yslPpiJkG57AZlcBK2KZY+UCxkYMFF/dBpaM=; b=BrePpKlaSmv7R1PrJfWEJdi9yh
	S6E6ohUoSpHlOU1wUTt0CfSKPXmS5vTBz+XIOxOP42k6uuY/m+Xb8utftaW/emWFek5l7pT/X3gMa
	gPqz178QWQmpd2qWRu34R9ZhvVPoHH8IpUxGlOOpzJfc3libyqeGxHyl6ixBuk3rWpPnQDmyaKpW8
	KODVal3hpast0Oy9xBWl2VpxS+aUs5SOZ7kyjH90LqBpQAZeYYGpNI0prcad5oKEBBid2uFyoiPll
	8rii9Jk1nuBrqQCIJZ+1djPIfCTbl/bi+0CUYva8Mwd1yuDcAfYIV9uGolKGmZCpyb73R2pe8Bj9C
	26/hibTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJz-00000006P1B-0S2q;
	Mon, 07 Dec 2026 16:12:11 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJj-00000006OSw-2buZ
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:12:01 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso34274165e9.1
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659912; x=1797264712; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
        b=nQv1g8TW9dxb+F8qfL6GbHAfbFmdFexUGxRq8alC5RtjtKd8upLCUvN02Xbxh27eCl
         gh3QX060cFBFhpsO/M1Ue/E6hvNJke1OvFhHje2r9bLE9EEtGGUMS+s6zRSUIrCRXf+A
         o+rkiwjHd+QvXWdVBGPuAJMC6WwjrZpR8UF3GJMzh/df877kyTORPIXiPxLMjb5POF+s
         qxQcWPDvuvIMIQPoszKhpaDt5tST/94D7t+lCHvQxliNjfO+/T6Df0neEuR4+BuOt/UR
         lDXAnUrOW4y2UViC6DWow3uRUc75oMdaJNvKnCqP80ph5v1Gr1Azjw4DCbvwsxDbwq70
         1uhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659912; x=1797264712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
        b=wqtUw42HWY76ULl6hsJMNF08OJac1iOAqTmvfImoyauGUnvy5D0mK0XGW9QQr1lReq
         EJk0swDkUhNXUFjuVR6g4BYagqbI95xzVDk3vgIQQ6k96x263wBmqJMalFPP+KJ4yr59
         y5vUUSl+uuh7Ll3hUDC1K3sXXUsSYnA6XSpOmbvK4jdeOSVygUDyALSyaf0Z9iP6heYB
         9tsX2oxk2p8+wipaqex1nq2bAHh8Yy6Atxrf5tORUPPpG6WIDrgOWj1PFgnfWuKb1z98
         9UCjZsZEuTrJQXMqExWyQMxcVJZK96YrUGJcVh43VKwXwD+kGkeDM6JePaEyi2KMrHA1
         ptYg==
X-Forwarded-Encrypted: i=1; AL+hErG1sSdOb7nih78X4SK8O3B5szzn6zfblMt0j4N+GKdiKLckgNzXfyH9WVrhRaCOZ3kQPeQO62Glybvz4Uk2@lists.infradead.org
X-Gm-Message-State: APuU4Z8kiQ1DkXdiQptNpOLsqfv229XwIC9Rh7moGgZKR20RewS7lj/Y
	/iKxk5AWlJYoOL77u8kjMEAVbeYhzDCDD64L/rxm/LbCqeX5S7CT+ZfGUcNg+l27xzU=
X-Gm-Gg: AZFdTZcgtz0t9tq7NoPmlru+J3wvemq3lrher4sNWA/iQfOpIv4a/EHb/ESFb6yV49x
	Pri0u44NFWeot0RNMYODmcxF5PcyOtEek9gOzhEG96gyiM1l1IzDKxCf4PRVqftZr9LQtq1HFOK
	pO15U3BRAtgCL/JPqm05+20/kOLw9rTHDMcIjCbbqMxUsyGpCs5dkpI83cpaYgrJ8QGh/s7ISwf
	R4p93Q7JwjdtpFpTha3hWWoF0qX/ORvKHrzHL34TlzswccVGX5gnQIW/YfeLuB9tViH3LAnN7lf
	WUPImB0s9fzICbGqToULkOUfDUsBzq+lZIuB8UZDTy9uqL5g+HvHoJ/EHNLCwBuQlYZf8/aRlni
	LkmP1QIHzLPhIUV3o2xcnXyEm2MjR53cnYWVkSdQ0RGU0uZDWLhTl002193R3OJ0MEVyl/8lRGw
	gXs1/xMXgW7qvFyon0RJ6G1WJF4O1OL4V9I2Zfq3onOJLte8lUlVcVZqh6tN3Gz9H/PiXIur42a
	vlfhflaVJvlMClpXQXvBKYL4c65GR4I0AmiITepy9u+esTUpCm+Qy5hSkM1DuZ0eALfU4LZZnH5
	wpsr1jiiUl+P2oOWqCfD11b+pnPRcWkAAM1KX0Q9sbuxQuh2+KvEmNcQB/SmQiqsL7QNQcPI
X-Received: by 2002:a05:600c:4712:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bbeb8bd512mr219739155e9.6.1796659911968;
        Mon, 07 Dec 2026 08:11:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:51 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:51 +0100
Subject: [PATCH v5 07/11] drm/meson: serialize OSD state updates with the
 IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-7-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4427;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=MdpSt5kOvYF6Dvs0Dwvt3jSzzEgpBD0pCKQ7vdiwEqA=;
 b=g6nB/XyTY8mM5t3xG29mR56KLxb0I4B7IujYC2+1PAVNfSe6Uy+tka3saB3LlvwTJF3MzD6lr
 9751tkwTMCyDx1sIbgRKGSl7U853tKC/FZnCxBb4HfmEa/KYSQ0ZUG4
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081155_740881_5C0FDD0D 
X-CRM114-Status: GOOD (  11.83  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 71efaa58c183..70acb034b812 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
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
@@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
 
@@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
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
@@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 85490a03d707..ffefe5ee1ecf 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -427,6 +427,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -440,9 +446,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
