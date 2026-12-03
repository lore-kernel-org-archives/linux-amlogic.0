Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A911F606A691
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fva9g4B+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EQtWmcw1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TQV6PphD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UXsH87POr/1ADjYpWm7ALWHSavNjQIebhvG0gXIog4Y=; b=fva9g4B+GtSbhoM69WvKip4v/n
	eVUaMvkVb+PnrJsoSLEWtC6Edwbx26iip3883/hQMqYMCJIDMF4+ERtlS31XOWJiQ51aG6QT5mHHD
	IFGlXvOTrBqq8SXDBRxKipynwho1o67hh2kYjyAwm75cEx0ZugdBgWV3++rtpZr34dqpsbHJJnCNE
	B810GqWY/en0qPhaKFIox5W9DLoBDjhPuKGBUaMahwQjOVvz/n6kQWtDGxDOzKgGlvD+0QhOnWvU6
	bzqkphWllBiczmDdzLDP1YXZ0BquP4wEtUYYRzNfU2g69pzkfbWtRyh9b57DbJE1N0XQZwzenUyv3
	fj1/fxHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNn-0000000Flfc-1Ah1;
	Thu, 03 Dec 2026 19:22:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNe-0000000FlWf-3Y72
	for linux-amlogic@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=; b=EQtWmcw1VTqh1N+265V/fzfqzg
	CsgkbjkiAA/D9nh2fePKaVD/J1ZtYz3/IIlxavuhdTfGJGh/buPp+VRp25KU4lhVlSdNSJF//gL+U
	ITHQYOZrAsVBv21uYQhQ8Ph8TLKsV21y+uFJdfL4egLIXJNXQ94qpPBRSraBxsb1p8mttjBiw4n53
	SAq/18fvSDLsiWNa/yFan5SgwAe3SYgSlFbFbcGComkh4RvCp4z+F3U6Sc6Bx63vP3odl0NcoPVgu
	Jcbp3qdUbU6WybD3ibPL8uCkW25yzf7n6ov6TeOyNBowXwfBuNzMiGY22v6KB5wpRm4GUCTii/ZLp
	gehWXzGg==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNa-0000000Dbgw-2wKW
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:08 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so872255e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325725; x=1796930525; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=TQV6PphDhwFHuAr23ukHbFiTGTdYUo/6d3QdustZWAmOEgvOnzxKYk88Hah7sxSqIM
         LFfvwbConRQhg7nAO6SmQALOpQgcQv6SGkXxOoug9ZNi79nswtZJbVN1rYO4LkeMS0iJ
         TZGRnm2Cvs+yusBW4EzFS7K0ZGbeSeRXd0gnXoxuH/1gJFzsnhOB4AlRgaKc0unFeNN7
         dmHredz7QKAyDBrk/PyXRJ4zooc1djYZhzwAe6/l81N4EJStYaeCBJKm5pNMj6Gt8Ukl
         s9m64mPsynXZkKpJ9cD7Cwj4PSLm+R3Hwdwx/0AF+rlaEaFUJwOFZcxVz3ZYuP9YVEKV
         11Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325725; x=1796930525;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=iwYnGyhIX9FZV6nFrRIBqXfjztQSvM75rwTL/p2a4u9PnOY+jTBc1sL3NnEcH3oKTr
         96004uxyM4bwtwQkh7/Xipua3TBwc/itNkzBLVV7YIzHZ2uHnWmdap3fs/axiVKmf9HC
         Co9RVN8zoABs4ZpjqidhBduif3Hsr2mX17k6rocVsVu4PGiG//PJDbIeVuO5gSpG7x3h
         cG9UXaK8MdcsEw8135hVGV9JjHewepiXtHB02c1y/SzzipHCIWRXE2UUqE4dvjnFLhy4
         iuy4ZK+3iJghOba6nRVQOA0RB+1kubpgVHfdIIY7oRD0oFhyEq2+OMnMb4N0qlgJK8vV
         TcAg==
X-Forwarded-Encrypted: i=1; AL+hErF1dFY+T4JH8XHVnAZ0CjJzXBp6pmP1jnDK0dHIPBi1p51/blrecxs/6w9iAP45LU2VC9Dhbj7BMure+f8Y@lists.infradead.org
X-Gm-Message-State: APuU4Z/Sv4sxYAg3/r/SI4prIv1xB5cYPWQtdBcZ7wV2GKtyQgkUTdLX
	VReN5z2QmDvPrIyCQKKgfDtvXchEdH3H9iAdkuMWkHzkzbFrZg9lQEgP22DOzwR4pCw=
X-Gm-Gg: AZFdTZe0mC/EYXKjaVma7iSdTtR3pOfCX5yvone+zafMPDRdUbrEZJHFQj0JJSgF0sS
	aG12DB5lcM/MUQLY4iVcp4Z3bbz0A5+baN2nzInRs3wy9N4TV8osnDe+aplOU10f4zmQPt5COo7
	I5kiJmXRe+aHKYaRLtzBwkMJsvDNCF/F6iCYDDHauo1miYtviS53hEilu+MjcXn57HVaU1/yzMZ
	LhPV/3EFg9b47K/stnrfJghF3R0+UWzpRyr/SeP639wPbxmzXIPxbtPX/j0DPvlcl0WcE+BIZrc
	G94oAJ6AjgqEE9s8XbeYpL/WMw7w2sPeG7IbjsNcS1u4q8qlOmCaXRH7k3vN1Vzo3SP1cNhiPMS
	2RSrlaGdltY82ehefsyKwcH4hj3LKDqEgcurA7WQqmAtDBqXX8/qhQqC058Lp2BicdXqx9NX9yN
	TEj2VhBucJfDfKjhv9oEk4p/uRVrGpz5ILtut7FxJ3MqC7DlNo1FOPLiJErnPTVvqiCXDgEAPg+
	S8vWb4LTzXiYjpBhmNshJut088VpfmhHw1MPT//pJ9ALPx4ZtlqgTbawnNbWUUL2yXRcOYphklY
	wiu/lY2x7VN4yxt0eUgDLTnpYrHbje97/fmmmSF/vQXJpKzd1xw=
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr860398495e9.25.1796325724990;
        Thu, 03 Dec 2026 11:22:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:04 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:50 +0100
Subject: [PATCH v2 4/9] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v2-4-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=7MVCkzlT6hR/WzzeuPaN+cjdSDSgW6zvl7frz6Ou1pgtlblhbs1Gi/K9DBNoBnqej6qpGI2N1
 xLqttwCFXk8C/cZ4zzNFVXR5Z/8noR/0i/67pZAYJd1DB9pl4Oz0exT
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192206_862943_DA8BCABA 
X-CRM114-Status: GOOD (  10.56  )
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
