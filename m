Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB19606A322
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/nrip/K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JMFv+Ntb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ASE8OHoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d1yPL2+8T51LSPQ8guOQGdzigMUYgyd/XaLRECKSyRQ=; b=J/nrip/K9Kf6x0HDhppCgSQJYw
	TolWbkOkaevOBm+FjQb1q3EyBoBWK2Z8aNdob880JJNW3lAa8Giq54yU9zIrcemVITzIt8/l9kA4S
	lLbZR6wxDocxxSYWHzU70V5+uLxExgzbeAkNaXb29mstrkIP/UnVu39rrtPv5MHpziPRsd1T+pINU
	u5obohP2aCElVnLx8NvNtKcg5m3rJdkhgabSIknjYpSUSRImQ8OwPM2i8aSBwdNympFC3c/w3DiLF
	o6mxmOwK83q54li9fIHvVAuWmOzd2m+HX5FaksX11G3lM7atqvxsbP5JK3QZoG5VbU8qFQIGYcC3R
	k62sbS7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOOL-0000000H3US-2yqi;
	Fri, 04 Dec 2026 08:11:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOO3-0000000H3Jk-1RIH
	for linux-amlogic@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:11:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=; b=JMFv+NtbukLP5r//7Ie5HejXi4
	IlrPVV8uUNFO6lvszrixB3PlJr3GBFOc6+rsQdqLw/AgU4CWRFP9Ad3CAVBqs9uUPB76nNbxP7ale
	0CP58VmVNObPdBGNnIE98x+XehHgU57ceIGKJelwbGraN2k1XGY9pK4dEQdHgOqD6SS62CR1qLvZb
	Y6h1pe8hWz5740tOksPzm4wbsUs2hjlJHnhbBvOEpX5klmNf9b6Qe4fFeEBRf0hBKhqUTO2mH5dFo
	lL557rOxafKF03MG1KR0CwXBY1vqI2PpN8+I/W/Ithxlep/XAn7ogl6phGcN0OHLrvOpKNcBCpidC
	Y1z8xteA==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOO0-0000000E9RB-0Wb4
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:22 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4aa5833c263so487499f8f.2
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371869; x=1796976669; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
        b=ASE8OHoLvXc/kPcopK66mZzOOR+sh5prXcjy/E8VjBfkoeDq5BGCAzhN7kdn8VdbZP
         67ZMP5GZQ0it86q5yKs6WHqXzBMXCYi188tDxpBfndEz0P7PxpheozTyxUrytfx6XHV6
         J2E9srFJXBcUV0oc0JL9E0E8K/1LX0bHVLrwhg4JFDgUy3F+Vv7kaRWJRit36C93YOgm
         5TPfTdRX2qQY7CppUp7gwqHyRZ2hZTzkJ7nF1tlssbEu2mDQMI3uvCjST2BsWpp7HWNA
         lVZd/2zgcs+NgIROrpKlu8Ec/2glM43aSkBzJpOGxpAH/s4AfOk6NXUAqJhbF44Xult4
         U+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371869; x=1796976669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
        b=X6QIKF3ARbuDcqiztPDXgGjGtXiHeUEACP5Ry0bcAx8fOuGHB15j2u0aPMxCg8VBgO
         lP1A5NyFuGbW75K+RdqWcDXgjkHO47NeIq1i/ojFcre1SVllas9foKJn6mZyWSLo9Chl
         YqNXX0F6U+FM7HGJZt8eIlBVhmCs53NlaTKtH8chZnpIsRoFLVb9GC8zTe7Yv7epjzps
         AIct6qCB+5H+zUiTsWhzDMLL++vEmmdcz8uh3d5yEOV3wPcFN2rCpS2zBMKuA8DMUTKM
         W57ySfa2fs6HAyStTxk4seyYliIo8e8lOwsuFVWK3ePVwaaccwNFyoRYeBeGb+RZ9JNC
         6UxQ==
X-Forwarded-Encrypted: i=1; AL+hErHrqat22cdsZDMUi5DZvqTeSKceK1x/99Tr0kf4MCc8PjX2Z9sBakzHVOM5Pk6NPBQ1JzjRLkmFL4qUX5h6@lists.infradead.org
X-Gm-Message-State: APuU4Z/XbGy9jL917bgNcWku5II8IjJWqyBQXsxj0hTufxQnDigw10i6
	pzomDyfW5HnsrkkX18UL8kTeelNvQzXgTU1+5KCMuDsBJyfbDq+CkpSUl0NnYFh+lXA=
X-Gm-Gg: AZFdTZfSiN4Mn3TMsT2Gi/nDmOunXDdxaEmR2eoXGeWBjhbYrpLz49dSxyFocX6Hrx5
	IL/Alk8giTxZp/4zcb2LCamp7o2oFAogarA/oJ8Xk4oIPNykG/ZshGDLfRlCF6bQ65Z75x+3MFI
	ntuN2uPr9Kg2aDz4FhjyPiGdUTD623uYLuVDFxobr+fFIcrve+VEc7pV9QIElI0REawopMTP+GE
	pprCQFBrvtpcZ9/PVYgaA/gXfJA6PUsJyJPbWVTITvmNj3Dy2GI6vKtu+uk1FdhcIQUUaldvRR/
	qB8IY0lbgAWGsn+VY1esSNZvXOA5ePnXdItdH0EenRwio4dwHTzJrx7iZMeWMJorvi5pNZHyR5f
	6232UY47iCQ6YhC+QaHNUr9Kyur0jf2h6ssLgrun6H7PTE4fLU6lnsBivioTHJggtnUc0G0k9L0
	jKhIVs7nLQ5WdYtDxItLcSLa0maladgiysoxubB8VnOaekDb1qMnvpaYiu/Pyg4eGFrj5h7kh5o
	Whx5wR0jhIudaSTXq+8RQWwsLXWUt9S/zfD0btP3g7ezKFQ6Gfh0ioCLYcIZWJ5dGHQuAziubOQ
	m4esCtwsm90MpAizfNN6QCRF7F5pppazV+4586kzcd7MAbtjrxc=
X-Received: by 2002:adf:e013:0:20b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4d1e8fa5e76mr1784897f8f.15.1796371869110;
        Fri, 04 Dec 2026 00:11:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:08 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:08 +0100
Subject: [PATCH v4 7/9] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=OkbhxHlf+Jp8Kqct4lS5d8MBTAj4TJfp5cI39TCVA8I=;
 b=VRL4kev5CCgVrl1zi8Rao/sjXq5cjjv2M6BoHHYNPHlgT3meQiJThdAhF+wY48wst3LXsWA8P
 AhB/dHL+2d+BlPVvNPkwaJzVSCbRvMSR+eq8oUfGEorSNb/Kl6ZwBR6
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081120_376549_75A60ED6 
X-CRM114-Status: GOOD (  12.83  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 7e8b87382fff..2a45f5653f48 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -425,6 +425,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -438,9 +444,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
