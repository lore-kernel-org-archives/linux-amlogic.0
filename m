Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0B6606A32C
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A2xINV6i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dtGn9lJ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BsjVU8r61Y8DT6gB7V+LS5PY1or0O2knowraXR/mew4=; b=A2xINV6i2bobzMXG+jPTVCY/bo
	4cPp65xlX81cMG46JeK+NgGG6pXA319JdIu54C8LETyGRXMRYiRv7bITVGDcGkZOfEHrFBHtEZewx
	rh5qYUyBETB2RMEXi2cAT7iVLBvRBV6UldHFStVPq6UslUCNskWbHGlyu2UNH4nQ3nzX34tCdVn0v
	8KoIPHgyvdEwYOOC+/ktyziVxS3mxo2Gey5kgswl+SbLW/bd4a+0SYCqIgl2TEH6mLW7Ez0sSyZX3
	EQ+6C3tgNbmafX+EZixfFLwNbaFcQH1GrpYvJo94Zdf85YEtiJ54o29OLN87QLi+IR46iwxlbgy8M
	4MnpROuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxD-0000000FsjU-2nk7;
	Thu, 03 Dec 2026 19:58:55 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwy-0000000FsTD-1SF0
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:42 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso165694f8f.3
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327918; x=1796932718; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIryBjok8Z1U25bjySLEKg4s6zT70qYo1QBEXsg1EUs=;
        b=dtGn9lJ54f2lBNnWHXGKGapfG3FRmHTH2SWc5GkAygOxSV2CdkJViC7mDovYBDUjkS
         Igzam6Es1Y8xF4ZpcD8s+qMlQg55JBaenU3//DJ/ZixvyT26dENPT2dfIZO3UJH65RXV
         pMcA7e0gbffVT2nxbrJOR76c0hi0SeOoGZ04Tgqo/9Veb5Oeyekx5+Ib+gzFSLnSfjYL
         AWkgU/THgvhk51jkygex0v6tAk92qMTgTBYYbCraS+thBUQSLyuvMxIGQuprMoMkJk9O
         ENcfd0OPxQQdtsYEbQdCn+7IBy53+ZinGAo2jrZ4wXD756e9SneLk0zvKaCNik/L943c
         IKvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327918; x=1796932718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIryBjok8Z1U25bjySLEKg4s6zT70qYo1QBEXsg1EUs=;
        b=sgsBegRF8igm8V43tWecXWsLFLALDq7Ue+4+6aKlOMnWhOqa91VgnJIKW4tgZquibA
         3UqObyHnUDDz7hKHCczIQv7kSFVVfHFZeIKByhuhf6GOSCmpoWqA/7eojtk6C+nZClj7
         duuc9ZTSI6dGT2mM1LWA2pFbSXvjINqPec0eGsi8apcB+v70+sDq3ZFICdv1Fiv1sW/m
         ZbFGVtb+2QSEMrUKA+lUZPhGmhixpBVZ/+dVyYvnPB29tGtucvcBjEO/9h1nk3kAL0oC
         EXaQVDG9WZ2C07DLEoTURkz6xRqQ1umMupfvfr2hCGQRXvPMoL8usnNcfD9CSUcVnSBN
         Sovg==
X-Forwarded-Encrypted: i=1; AL+hErH2P+ZJVTSrTtJVq3ykeMT9UOFFyoQt3G8y7fLTeEC468+s6Xf7mQd5nARKKa3lm63T1WGo20Uwd1JWpFZd@lists.infradead.org
X-Gm-Message-State: APuU4Z9lwO74kTElf4ecQPPgLvEjY2exsRUQ5oVY+lbMfjeKtQlZh1PA
	yiQ5aKo9HgB6CDooezID86OwctpJuKTByAYji/EdwmJs41jwLf+Ajk1vKKDnHNpqfR8=
X-Gm-Gg: AZFdTZf6BlmuOXe4mGyACohlhXym+OYLOp83+TRzeNAY6cvNg2NRwbD4U8w+VxMjD34
	ewfG35gPS3oEYHahctWSnzHr9VOsaiK6Gknsn4uUf64U5COBL+H16jDyKRMDPnnK5K0GL71IDnz
	LYOvg16fNRalgAE8q81khT5rgPD6VGSiRiXnTZZsCHx2+VZQaeGMnVit2VNTyutyhgejf85VL2x
	KkJFW+iHl3Ee5msEfIYv2vwQUcGoUYG95jcLPhzSCUHjtz7YoQ7WXkQUCNQZxhRisFio34cq5aK
	M7HJTbSpuar3RcpcVrFlRPKuzcP34lWob7/m7edW2LolNr7N4y4rMAOa/UTPzTBMAdgt0wmd/jJ
	mMsPUDtOjL6iEZVZw2HCQ3UqG4SBj+gMdKBi/LqfecRl0fPCXDtPRhPGatV1H8+Zuc4j/1QdQlI
	yubt6NVRZUshxoOcgm6YLQkrSAuKwTTuKPLlLuvpMh8fVOu9FE7bBhYV3JYic4SvaC6vNEwh5Vb
	YpXaIua+Aq2pjCjdTVvgj69XRq0KFrBtCgXohUcYaq6UtcdVdLFaoAGTosM709sGAyEabbgmr5M
	YpZuQvpyxsvXVeqP7CMlWNQLTzCrgtwtSUALFtyxGxR9o+8IlPc=
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr906871585e9.34.1796327918549;
        Thu, 03 Dec 2026 11:58:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:38 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:55 +0100
Subject: [PATCH v3 7/9] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v3-7-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=fqjC388oyBOIEjX8YSzN/fhx/4Pv/oPRyFtLqpEN9ko=;
 b=TbDM/hLGTceB4d8T6VBv2+ZYmr2n41laBRx+yeP13DjOipmBDZaEBbWvykfelWJncTNVksOH2
 gJ0G8/bl1dWA53XGtGxsqQ6fmAauMRpK7kTh1wMPbki7P0G2GjhJINe
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115840_450831_4677860C 
X-CRM114-Status: GOOD (  11.95  )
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
index 79b86d5338d8..ab3faa8d5226 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -408,6 +408,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -421,9 +427,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
