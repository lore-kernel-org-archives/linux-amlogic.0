Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C8A606A324
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SOP9Bod5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g8zaX9Cp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D9XU5IVSCzGLVpQ4iPRInrGByAgbmlGjmwiyAnuj5Fc=; b=SOP9Bod5GPO1JXsXcKma+6CPIK
	nT/O9bTFy1duvPFCR1SlYIsaNeEy9b1mEfQhPnyll3nLk6TVzzVl0w/ptmH/LvZ/1Rytn+pvh+fR2
	i2WGWGFdNC9xx1rQ/tgcLRYgePpFImE7ye9WoP5FneSrmIm4mBLdGFaVWCi9W3sh6TjKpVafEhOdE
	b55gFyHqvUsddQixHrmHsiFTNEY4DxW55hjGX/hhRM9FDGoWLdmq5+vnKiaXTqo8p5yvSOuI0CCdX
	17SMntsRdb8NEGexOTwbHYsY+oRijyz2wPLHTjfpauoLGsZkbiY0Gcykr0CVEne52atoN9p6TXagr
	GYwIi6ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabKN-00000006Pis-1xd5;
	Mon, 07 Dec 2026 16:12:35 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJl-00000006OZc-4186
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:12:07 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so25236515e9.0
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659916; x=1797264716; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
        b=g8zaX9CpzjXFRsCQKHNpej3Iz/ceidD614XE/zIJQAKh0GSVBU5r+ZQR2UcsGd7j4o
         WOZWR0s84YRQ0YF+WYMaoJkB0M7clcHRGX1WAtw92qtenoEAvvxRcf2FOZte8Gte0QwH
         xFXWGtPZOb5kjxizeMmgUL/AnzdpwlLoWy2Cm85yZH1CXNb4xf0fhMSAwqwKBArPvxfc
         daIbRcybWnNcVc8bQ2dYAu9G9TeRI1bA1rushVTvYRDj+8jiS/F3jr8G5zuqkA/c0VuD
         U68T2PaG2hm2x8ozJBV1p32uqr1H0ftV9NCWqQhExbhwA5RldIQZNnHKrviTwp3k7VTw
         eusQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659916; x=1797264716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
        b=SUaW4kkelB/2rfubWRWnWInRcBxgT427V9kdIYeFwsF4iElWIE5dZIb7RswALop6pa
         klnIxUy7CbcbLrnHV1yiJHRl5c2GF9ksST8ZTPAaq8G71hTbZAU2vpR66+XgKIKR+Hi8
         lKiHT24DGHDq+HXhqVc5zmuZu2nNa/OgXYCzk1Y+RYOoHQxHP2ZfJwB4n8jXPx3ldIex
         xvyCQI4vS2eOE6OF394CRYs5dWQYmwoLKYdqJLJUotYc+yOXAGq9iqItlEwMrGY2NDHU
         nAuNe0kXw175//CGRGq6yvRWQ57jL2IlcsorRXKb19FvIC3ULNWgazhdD6d7onpIMXLq
         OpPQ==
X-Forwarded-Encrypted: i=1; AL+hErE96+el8gkDROl0DKMITP2be0hJm+GXFIaCOusbtyjTW/7+sDcGt42/U5zXsMzXobBPvXT+5jvudyRhJQr0@lists.infradead.org
X-Gm-Message-State: APuU4Z9A79otO/6gAGZ9sqraFSeSoDIEaN3iYv2iwBzmaWN2eY4Vpr03
	80gR1D/bBcFyaPolaGafxYZBxzG2g1EJSU8MOJ6IR1vxuasCbS5aWpFs7iaA0TWGjAg=
X-Gm-Gg: AZFdTZcdEhN8bi5Okz7IR5Y7EBhHbfczzy0Pzz+84AWf5pVslnNGaDrzmVNgVWljBFa
	h1WLn3os2TPhupKGWPcTsyTGCIrcE/MMGVcbFB7bFoCiGAqYaxi3n8i5fgjRsE6fgOJkU4AasJg
	CS3SYNniMlL3GsqeeyWI9XxoBKeHaLXWeK0liduHWzsavLl6/VOk8gCfodlxrkhNW492330TsT/
	hitS7E99sdyp3xHShQo19HvzHoUUmnvmqhgB8rrRmSMXlYmxwZChzFvixEobtRpKdioBTC88H4S
	/qU0dWLa4acaUWeMoGxr9G8/OvgZaRSHrGvNdYfhALBFRPUVi5niYKPb7pnbMqWZPsGNHbVMVsq
	ub1F+GmZ4XoOLB2VoiwPl4m1Z0xdW7EacrlWsgrCH7FmE8mtCijyvNGawLx04I3GE6o2n8YzNDB
	m5n3sFCnTCpxcdsLiDMbVL1Yjpc6nTRgomRZ7h2yxGQAzyz487S+1pKdOU1gQQRKKenPc/NbUEL
	iu16g/1xE37Mwj0KyI45pB3XGEvl9omHD+D3HU+/cisVDEy1dYiK8MDNnHEvGc9+4sDZ54ozBPV
	CMQht7HHYAyMKxCCYblHeHQ8diJDdXk+ZMkT
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr230099065e9.2.1796659915622;
        Mon, 07 Dec 2026 08:11:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:55 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:54 +0100
Subject: [PATCH v5 10/11] drm/rect: avoid overflow when clipping distant
 rectangles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-10-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=5475;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=un0yF3Qvdkrra/T+Og68sLxSMCTrLQbsLJFfldffoBQ=;
 b=RDv92EYPPID7S5wmA9LiFbh3dMRALhrI//9w+GvdJ7wD2dU3mlwySqn7lgEG9kpnbbwiOAwKk
 hSbtq4z4jD+DvFheCPPnSomeb4Inkp9sE8amb4oVwbKPiigbxagpCE5
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081158_080392_D6200D42 
X-CRM114-Status: GOOD (  14.24  )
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

CRTC_X and CRTC_Y can be INT_MIN. Subtracting that coordinate from
the viewport origin overflows an int and can leave a fully off-screen
plane visible. Compute the distance in 64 bits before limiting it to
the destination width or height. Clamp the distance even on an empty
axis so its extent stays zero.

Fixes: 3512f976d252 ("drm: Add struct drm_rect and assorted utility functions")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/drm_rect.c            | 19 +++++++++----------
 drivers/gpu/drm/tests/drm_rect_test.c | 29 +++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_rect.c b/drivers/gpu/drm/drm_rect.c
index 492acce0516f..bd20a7535620 100644
--- a/drivers/gpu/drm/drm_rect.c
+++ b/drivers/gpu/drm/drm_rect.c
@@ -52,15 +52,14 @@ bool drm_rect_intersect(struct drm_rect *r1, const struct drm_rect *r2)
 }
 EXPORT_SYMBOL(drm_rect_intersect);
 
-static u32 clip_scaled(int src, int dst, int *clip)
+static u32 clip_scaled(int src, int dst, s64 *clip)
 {
 	u64 tmp;
 
-	if (dst == 0)
-		return 0;
-
 	/* Only clip what we have. Keeps the result bounded. */
-	*clip = min(*clip, dst);
+	*clip = min_t(s64, *clip, dst);
+	if (!dst)
+		return 0;
 
 	tmp = mul_u32_u32(src, dst - *clip);
 
@@ -91,9 +90,9 @@ static u32 clip_scaled(int src, int dst, int *clip)
 bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 			  const struct drm_rect *clip)
 {
-	int diff;
+	s64 diff;
 
-	diff = clip->x1 - dst->x1;
+	diff = (s64)clip->x1 - dst->x1;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -101,7 +100,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x1 = src->x2 - new_src_w;
 		dst->x1 += diff;
 	}
-	diff = clip->y1 - dst->y1;
+	diff = (s64)clip->y1 - dst->y1;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
@@ -109,7 +108,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->y1 = src->y2 - new_src_h;
 		dst->y1 += diff;
 	}
-	diff = dst->x2 - clip->x2;
+	diff = (s64)dst->x2 - clip->x2;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -117,7 +116,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x2 = src->x1 + new_src_w;
 		dst->x2 -= diff;
 	}
-	diff = dst->y2 - clip->y2;
+	diff = (s64)dst->y2 - clip->y2;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
diff --git a/drivers/gpu/drm/tests/drm_rect_test.c b/drivers/gpu/drm/tests/drm_rect_test.c
index 3402f993d7d3..a5cccde28fb3 100644
--- a/drivers/gpu/drm/tests/drm_rect_test.c
+++ b/drivers/gpu/drm/tests/drm_rect_test.c
@@ -39,6 +39,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 
 	drm_rect_init(&src, 0, 0, 0, 0);
 	drm_rect_init(&dst, 3, 3, 0, 0);
@@ -47,6 +49,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 }
 
 static void drm_test_rect_clip_scaled_not_clipped(struct kunit *test)
@@ -210,6 +214,30 @@ static void drm_test_rect_clip_scaled_signed_vs_unsigned(struct kunit *test)
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
 }
 
+static void drm_test_rect_clip_scaled_extreme_coordinates(struct kunit *test)
+{
+	const struct drm_rect clip = DRM_RECT_INIT(0, 0, 32, 32);
+	const struct drm_rect positions[] = {
+		DRM_RECT_INIT(INT_MIN, 0, 32, 32),
+		DRM_RECT_INIT(0, INT_MIN, 32, 32),
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(positions); i++) {
+		struct drm_rect src = DRM_RECT_INIT(0, 0, 32 << 16, 32 << 16);
+		struct drm_rect dst = positions[i];
+
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &clip));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+
+		/* Clip the opposite edge across the same distance. */
+		dst = clip;
+		drm_rect_init(&src, 0, 0, 32 << 16, 32 << 16);
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &positions[i]));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+	}
+}
+
 struct drm_rect_intersect_case {
 	const char *description;
 	struct drm_rect r1, r2;
@@ -545,6 +573,7 @@ static struct kunit_case drm_rect_tests[] = {
 	KUNIT_CASE(drm_test_rect_clip_scaled_not_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_signed_vs_unsigned),
+	KUNIT_CASE(drm_test_rect_clip_scaled_extreme_coordinates),
 	KUNIT_CASE_PARAM(drm_test_rect_intersect, drm_rect_intersect_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_hscale, drm_rect_scale_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_vscale, drm_rect_scale_gen_params),

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
