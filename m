Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43684606A681
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxQxMI7l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Saglid2u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UXsH87POr/1ADjYpWm7ALWHSavNjQIebhvG0gXIog4Y=; b=jxQxMI7lVKa2lI1efFd2Z1uGLo
	uQIwfNNaD5lXW/RChtGtFgDnUT/eHNZtticGhNT81pXVpMBgLjHjOrCLB4ZjfhGjchsoiafP3/riQ
	5+EdYaC7Za7YdPb4NeK6g2VbmpwsCefe+xmMAU7uWjtf8pzwPYlADYn9aXWBpQUSlKS6mTGwTAKOX
	EPCsVkmNrFHgfUKGZhx3z390dt8ZqB8AkwKiFFzgBGTySkift8v7irM77p9ib/kH/eaH+IHzbLHU3
	Rgwo4U9rR6v6CCLN6VFAypthdBspO4WOSDXPKwioIMBXz8jqeBguYZwX7cHQ87yrPvAc0i+UI4u8i
	yW55wEIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJw-00000006Ov1-1alf;
	Mon, 07 Dec 2026 16:12:08 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJf-00000006ONR-1SqD
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:12:00 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so20181755e9.1
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659909; x=1797264709; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=Saglid2uZcTqVHWAt8RsaV8mjpu3u3LrUtjkdKPC97K1VnX4BIXsRMXV08sjYCfA3O
         lh6YDcBfaUl9Hmp0pQKO2Ylqy/VG/X1/nD1v1ezSvgzvaCkz25W18E1J3FGd11sUa7QM
         9zY+RuuYEHRwkPM+7OIhg9ypdS9YA/utu/VEBIEJb+Aad1qvbX3o6iP16i160elPu+it
         b7cdDsIdNn3VK0bpRKkHWCB0J1VEkkbSvbFbKn6cNZHOyIjMsPaRFl9wppSoer/B8CHt
         dIQul1jg24i5QkiwwfThyGnr408sj10YD1lWdgNDd5egpSC4tfjsMqxjpsK+xZa1k0sB
         qgxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659909; x=1797264709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=Lk1xLfdYYOMFfN9T3qUqbaGXnJinz/pYKk6sP0eYROZYbSn2YkoW3TN33I+vBqY8En
         vVR0PtTx0GCr37c2jKzrubIejCXF4m6hHUFeQ7xtBYAYTG99Bm7wrCA/SmGK/AnleSz7
         b2XwzDzjPmudQdsv8h+7rQJzpUtq8MUqjnxdtSmX2uxqP+h7Fz/VfV1VFDHyQaN2bK/o
         QPqBFzUoy/FmVw8djbbzl2FMtbFXQLBVmJyzXaFmiNXWdpyG6zRSkIn6xyYdv8mGsVHd
         KctF+3IzjknjF3+XLjBGyiISc4RL+WNB9gU7PmNAvJcDX312/00aqGmfxjtKGoVub0sQ
         FPFA==
X-Forwarded-Encrypted: i=1; AL+hErE44ymIPA7dtIYMUEISCsC9vWuhkl3wAJmqzOy7S+jrVUWjh3Zfvc1PDNx3t1DHqUU+HurGM8xA6keoCJQP@lists.infradead.org
X-Gm-Message-State: APuU4Z9FJFEWEMNuQ6YQ6YaDe2ZHLeg0T6qbnYyALu+TCWJuNkFnLFtW
	1VO4ypoKzMPPgpypaBEJWnF6kS7SHXtH1/kWme28Fecvrazwd3aaO95iTeCGm4GSoNE=
X-Gm-Gg: AZFdTZdkcITJuf+/JCPaw3pZylCI4et+atJnEy6ZSoBRUGn7zkHqnmcWPKPurjeipvL
	G01JOB49jBFAtouNr/a1Lr/7mmg+wDcZFLmRSdqOx725Y591noY1dTwxuPxHnjzYB/mH1VeUSN+
	rFRSLie/L3jacPPqsKBof1MFMOjhT3qCBXo6uBETHIKxuvrzsfaV2aPjaSBbq9sp3sMG6WXBhKe
	wSmnPidEfgV1wq9Bm9gUDQk1Wpk5r0JxLWiUgmDjhS0hQM7meuF1WA0QFv5p7/HlFXkevmW2g1O
	eAIrlOcGnfkLAZUfj2PgBC9AdLBcgdxAEHxVPPuRcpIc39UPnmd4agzBIj1LmyK3YxJ4sHnerjj
	bxUtmvQFaxOh+2vVQzOfWL9X6c1XZ3DZf6xFltYS8dM5HFf4NN6qWnEBxG0Pcf2BUh4iyu3Pm1C
	V0GVaYsBO6Z2f0lXcxWjV+X9mtboVyD0UEY0Vg17S5eat+X/juAd7BdDnccxBnK0YMjDpB++FWB
	wZTvYLRo56cKFYtZXkAyxmUnor6Tv4AjJJrJcFCtyezrpVK7rHBGj2BCGl3Do55Zfn/vJYA80bT
	yrgvI6kX2zi5ntDZ/utW/UsHd5AlZ8pBdIMdGTE/EKwmQoOlf2o=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr240280485e9.8.1796659908653;
        Mon, 07 Dec 2026 08:11:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:48 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:48 +0100
Subject: [PATCH v5 04/11] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-4-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=6cUDwx0M2GMqiepfHlAnOgW6+LDW1JRQbWh6kqdc3FWozi3Flom3Bw+QEBE42wgznrHo2JDRo
 ZTlhdjMPSieBe3NhwlaRfYL3Nyn682PXh5w8XqRgOsevhX/8MuJqK84
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081151_436731_A541445B 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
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

The OSD wrap matrices have the same register layout at different bases.
Select the base by OSD index so both RGB planes can share the CSC setup.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index 2716d970fe8c..f618e6ba4731 100644
--- a/drivers/gpu/drm/meson/meson_viu.c
+++ b/drivers/gpu/drm/meson/meson_viu.c
@@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
 	EOTF_COEFF_RIGHTSHIFT /* right shift */
 };
 
-static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
-					   int *m, bool csc_on)
+static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
+					  unsigned int index, int *m)
 {
-	/* VPP WRAP OSD1 matrix */
+	u32 offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 -
+			     VPP_WRAP_OSD1_MATRIX_COEF00_01 : 0;
 	writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + offset));
 	writel(m[2] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + offset));
 	writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
 	writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
 	writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
 	writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
 	writel((m[11] & 0x1fff),
-		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22));
+		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
 
 	writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
 	writel(m[20] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
 
-	writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), BIT(0),
+			    priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + offset));
 }
 
 static void meson_viu_set_osd_matrix(struct meson_drm *priv,
@@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
 		meson_viu_load_matrix(priv);
 	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
-					       true);
+		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
 		/* fix green/pink color distortion from vendor u-boot */
 		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
 				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
