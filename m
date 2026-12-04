Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A57606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bKgUkpad;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gYM8TzXp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UppQYvEM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UXsH87POr/1ADjYpWm7ALWHSavNjQIebhvG0gXIog4Y=; b=bKgUkpad4XOgq0PQZHs056njWQ
	5erJ0pQzc2qv32nauHWbsSNcO/p6wlZQwSUrLK01vDLW9ZaU3/CZXXp2rNaKNu+jN9Ri99eoAkLBn
	VTkRhqvdlixF9Nr3nxl0G4M9aljO4pQqPuiEoXAB0UIL1Wbq9rZKr/Yi/zxMbuJPQki/IplRAaYNU
	BxUImHeBqMG/DzCvWYFjCCVAlU6tMEuFhm572Ef8+0r6z2YYzx6u+1RoEMSwwYHEgn/VEXsmnCXIK
	G0EDvoAPF3Vb+8cxcl986uuqJs66MfGS0Y0NOQI2Fwe8ywS12XEe/RLcNT+3dm72JKY47TrzVsA4h
	iHMKMtWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONv-0000000H3Gw-07Lq;
	Fri, 04 Dec 2026 08:11:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONq-0000000H3BU-0RLK
	for linux-amlogic@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:11:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=; b=gYM8TzXpZHAaU3vT3Z5b4jUGqb
	kZG5IhPQTIGSEaWsnGkGeYkOpfyy6NdaHY3PwWO6bkuDBHdr9+AYtc43tLqwT4saARKdUZtKat7KC
	mDj4HYXmA/UNKZBiILAyQP5EYEISbrujJCH9I8FiC1b+/5GruXRDv+Bv2AnZ3c2o7cmflG+q7zyPq
	JvQho+6Iegp2Xkdrce3m5eQkdkXuj/QSMYSni9k4D0mF9INaWdGCHIeM9NGFDaupmfuNQLwT2s0iX
	sA0Cn96Rw4ukjbBDvlQnjF8sPR+xLennWfvP7QvKG7Edeou1lzgmnbCH2rnjOfu1osKW1bGqApgH/
	pc3WTF5g==;
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONn-0000000E9NG-1xyi
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:09 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so4998615e9.2
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371864; x=1796976664; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=UppQYvEMK77qlnkZrD6C2xlSpnsCIPN2UVIPiUxt1EUB8x2JdkPi/lAIajMtIoQNaf
         nPgi/cUpej4WnwI7GwEAx005ALoKNA1XHX7q6z+GsWoSXfKiP25qddoMloDg2bquVOx5
         QkCG/vfSQqjRkNlCkxxNFQiq4NZDLqiG87UHpfe73DCni5w5gZXECLhFbmCf/sA4t9wS
         9xXrEYGc2t+khpyEqOPOVnTtFrMS1xvk8mVF5RRF5shehxFgV8X8Vx3SjsV8jCKvecgC
         ntkR7HhQR2p+0+MPLB29e/VbIh+vsR9S71ZrMygSeqr2BYfSS2uhDbBRsbteJf/lc/+D
         lEbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371864; x=1796976664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=S603eQkclGcG7/hHLJV1m8InO7ei/BZ1CncQmNJ5jcz01m6C/OafB+KkWQy/oFLfVE
         Ve4FI4nf2Hw6qUPkia98xtzfqTl5JL3WTDcvjqi9Hcg+aDYU3bWFT5YpmgT/FXx3O3P7
         CgQQHSts41fy1yg5xfzBvJYYQv1RSlW/wn8akKLscAc6pUtzN0PqtTA2HfQ+Ho0I4a+P
         2FpEMX8hiINYeQtcIazMpUCFnwnW9qzVJFf81r3HYld6fBWL/FyRGh2BygGOYDgnem40
         7NW87ZgaKjVN+Z5O3q9R1gGmyoL16G3LBVFWVZTKNf1PT9ic7+/h0JzP/FoMmpXI/fNY
         zfiA==
X-Forwarded-Encrypted: i=1; AL+hErF/RbgYQ4XWQ3DZvnz7tKtKCqT3RlacKY3FNrg9OD6WUpWBAe1Wn24mo/A7h3LxyKiQK2wLktBFXhe7CBJa@lists.infradead.org
X-Gm-Message-State: APuU4Z9qCOlhW+CXmKw2P6dyXmyqz8au00EJyim+PkB962TalFeNKYXo
	gEZNcvyRi6WC1/lC+vkrl/9EN8ryKF+u6RX2/LxkEVlfJnZg8zi/XeVTVYoxEvVHNX8=
X-Gm-Gg: AZFdTZc7AJkIbPvNqT3HeufoG8v39C9QkqN7vsMs4cTn1VV28mg1qDVQNboT6YfzV/e
	vstcHUtE3VGSKPSBNFVRkKo63rXVi8+u4bjg6O17y68N0Fsm+TA8HjWjUNG8VRK5MTXKNwjb/Tp
	Oyv1OppNBPR+OrViaUEdVR4Z8DOdwco3gIE3vZtuh1tDsCEAqc+WMvzNHAyI/JvwjkttLF5c8ml
	3/yLtXFrl+q3ZTeC0T8wf68L2mI4i6rtcj40APMXcWVXYC/tZ2SG8eZ4SnNy1n6s0Z/cUTLv8qK
	22lJXeYPcTZaWVk7drkYtxteI8uF5ctQJAI3wb61o3erv7OXzemI8D1mfY2W7YdyV2d3jCyI5CR
	XuOT3bvURIkwzeZKR0PtcqTC0D7qCeUnX/5Z5S0XHuJnQWqXrlZf96V6cNEuWIhaQyaDJ2ffhLC
	KhKB2f2Wcu/5rKe5p7UIgZmhkigfxB57livdfPMVTjc21r2G2Ew98hSgpLrawfGKosH4LyBQj7b
	M0yBV+H2LCdB+Lga9C/nFFr65944J1NMXmATJzHmSr8GE3Lo2d4IVHGMTcp4TrKdid9yWQBwEHf
	79bXDgnUxPcsycdsgZ71ATFylVcioeztDcx+eWP4bvdA0STthuQ=
X-Received: by 2002:a05:600c:8b4b:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bbeb8bf232mr20493835e9.22.1796371864534;
        Fri, 04 Dec 2026 00:11:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:04 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:05 +0100
Subject: [PATCH v4 4/9] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-meson-g12a-osd2-v4-4-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=oAbWnxKPpn75UdC0k5SVBYZMWnYW9MxquXw5ECiUMWhETMRnLYpaQP36F2Xek5uA3gYj9oXdj
 chL9YwR1lRxCf0eDHiexWZy/akKHn5gBi+2QPnkwuKhbynLa6alLOGX
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081107_467824_66AD83EF 
X-CRM114-Status: GOOD (  10.53  )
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
