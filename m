Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA56606A695
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ix+VymkU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=c04ZPJvB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nPFFpzoC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UXsH87POr/1ADjYpWm7ALWHSavNjQIebhvG0gXIog4Y=; b=ix+VymkUDCkeBeV/XHQa92usS7
	qQPyRNlFGtJnv+nn+tpQko49Wz5Phm7rvbcwBAj1dqn4+Vv2Rv/WOjYR2Z0Ns1WydEDwsAPyor8M4
	5HwpaCAc/GZlHEmE+tDsnWXhsRwgrCoE9lZPElvqXSHBudIpwzAFL7uFQ5kIpQWCkdExVG4sVSIYl
	8l8HTFYNqu+IasUw8ECY+fE+nvy8EQzZaftbKvP6z7XQtkWzosD/f293jvSMc6ekwJMWVdSG76ZlC
	ovwsHAIPxG8Fh1nmUIZwftVp5vQMEqvl86fN2WgBz9sV2xkdKTjBbrb6gYg385cd20j2w9XgJeJv6
	i740etgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxD-0000000Fsiz-2HXu;
	Thu, 03 Dec 2026 19:58:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwz-0000000FsUf-03St
	for linux-amlogic@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:58:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=; b=c04ZPJvBsQatCgdezqGtlCpLS1
	KNX7Epq/awoC9iKr5InzvAK9vKBC/3FZtYiFr0NIsflE8Gdse6/SGSU2udYkZHrSpj2t3stEj1hEK
	2VUhoBCFiy0vJXS5lt6j2/+Iukkc1LwQhhngJ6WJ/2rplqgEmbaaRR4adg8xmRzQAqRap9325nevB
	eTjGi2hNvz0ecmx6mH9u9iIaZIaJwjpdiYeoj2yUDm+mAlZSCD0vWT452GFcMBBZA8IJC+vwQ9O1W
	/HHaponM2OmoEnEVJGGxIZq0tigdKgysS5NlZFLNIYC3zoH7+OBdReiYbwqrcDe3a0N4RsYijnsA2
	IIGDQ2jg==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCww-0000000Ddvi-0fwv
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:39 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so1651785e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327916; x=1796932716; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=nPFFpzoC0ao9ZvV1E4eh1NwwSPEYmSFpShfFkafHK7w7t+LSmlMBfE0vw/8Z/FpnT1
         ey4yBUQF9KZE4cipRRuTU8L51b00+V3uObwf8M2pw6EY5CHhvxqpKS67LUqDjSc0qXUb
         E1fKxbIXzivk1OgIbG1evRF5bLnUXqMn7fC0VS2WHun8+2dev5COz1ixaWxWVdP6li9b
         O96oo6MHV2feJi/lEn0N/lZNETYP5n4maFhrpHD4p82IhmnHryYta0PE53hrwYjjO1zh
         zUkZ0vAE1TrawHu5jQUI2PLX0NAuCpUva2/kT04PlqNWbInh5D40s1t9n5E2GQ5Tafz3
         EVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327916; x=1796932716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=r50Ga3xAKuXpRPerTa4R0FJzdMN17a2w5FGx9/kI+Xhu0Pw5Sx1w0105cdpZQ3VHXF
         RdP8wsDm96C1rX3tXCYCZoUzVPqvkitVJy9P2jctoO2G2yJAFDmytvMOINI/BJ+thJ2y
         7fgNGQi4N3A/C1qTX5pHyRHnYpHmo1CwPJQswNpVZp+ZQcwk+6vK0H3dT3pMvrQ0k4fL
         nEkLtg2wto5ag6o84q8sywe4Dww3Ldo6lDSnrl2eZmh4UXUQ5XXx4Jnj6tyybW9dQkxM
         LbSb30NhUuPNaO4RTSafVviU3ScDh2oZpfR9NjZt5KpTQd2FOXjM20l0a9EFUNs3ECD1
         tQFg==
X-Forwarded-Encrypted: i=1; AL+hErGuVRPt98/NYeiLIU0Tt6P/d8+snWVfN5X5Kco7U8MH5+3CF9Fx2XOl5kNg7XPW4W6wMu38n5M/QV3kpNKd@lists.infradead.org
X-Gm-Message-State: APuU4Z9lmqVf8SA3xhrpn5c4LxLBrWZqVWmET3qMYSM18OnNeUXnOy4i
	YrI/VkKc4SYoJ3nEhog1OQWjNpdw8tPeb5ippASKCsKKZsk8xxVZwaYrcurdXFj036k=
X-Gm-Gg: AZFdTZcjrkQ4vqOKNQw84g+/J+uYzUetdiEZqMnwU/axy2YH1zPP5q1yx4py5U0r9Fz
	XSabsQSG44AW+s5Gg0PmGJZu/eS3879ZkOP4CorKj+ay/j7HPmXvgU03fg0flGQku2Qbbpx89f2
	KX+crNDJZG92YX+8HMXRvh+4veBcVDOjFQv5qrK7tuUv6nhg2QP95V8ugRvsiDjyPYYK8vIcl37
	+gLxQQt9mN9A4wShZnIFNeqS+edA3VspVR44LiK46rUti/Xp+Jy95TzzrKP3GXojO9E2pyrB6+p
	A011bb8HcS+fChtOu5wJ9/ps78h2cwRI5lwMUtlTgMeV9Ziq7OtSYVDgUheu2VjzZMA60JS4b4n
	AhDXu5lqi414a7mLhTqnDupqSHJ8QLL20aul7C31G+j13x/k3oOJyxtAVW0+WtHKYCdxPtDDlzZ
	AVfuquYQXvTP18aDQ3VfZcFcTuvVTnX929uFoNkXryl02UHPIj+w11cv2yEXQ3H7HwLQRQlVGOV
	hDLv8x+q+PwVHgexEcCfhXj0zQ5cPh/KQ+wn7g3XxsQ2j3/1M/hYjd+e1tCO56xqy0JTuqLXgwB
	8aewzTHb8q2h7l8qyYgrYemSK2mXD6Ka9NCK3W36EBZRo4IBepI=
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr906166535e9.24.1796327916287;
        Thu, 03 Dec 2026 11:58:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:35 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:52 +0100
Subject: [PATCH v3 4/9] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v3-4-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=mKsMMeItudcj1GkT74sJnL7vIYkzmEbCGbrl9m33he76dbWatXea526BLd2iYsRZb8wuCcxUk
 0WkFf+AkxhTCjSrsrFfrJU/6s7ymFYWR+RffOaTtPn5cYcknnyyk71d
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_195838_234785_55354F3C 
X-CRM114-Status: GOOD (  10.55  )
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
