Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F12F606A686
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fN1i++Y0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=myDohlO0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WTGmAlH5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W3T0WAlBgRQHO66Y13ttC72baeq0Li5jAeVmr8nQlOc=; b=fN1i++Y0ENiknPKMnl2mwpfgjM
	xZhpGkoJRYGZj8Vu0XTITaHeDy9QbUy6AE+EMxxIyCYZiTT7oXmUpwPIqfi35Ncbubb4MlrENQl0v
	WgjiJuOlFCl+0sAyhc7bttNx27Edx9bKYNNS4+mMkwttupuxb+WAsuiGutnW0XyZGBAmUPEKv03su
	LJQfXp00EHg28p6R4wpcS4z2ziNOsFE4vFxVNqDRNXQQFyKbySSzmH4Wy6SS8yfjgnwLNdt8QNB7/
	q8vJ70RO3AkqFCAQ79+7zqSDzkADOFR901T4w1prAW3SXikmnQAwHusEzEJ6cY11IFqdsQbH3mqvO
	/C5rlliw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNg-0000000FlZW-04Af;
	Thu, 03 Dec 2026 19:22:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNe-0000000FlWS-1vwN
	for linux-amlogic@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=JIqT0r/4mBPTKqj84cRIk6QcOMmKlSiIhm2JWprLtRI=; b=myDohlO0hhPoM+0ZVyoqeehx1D
	Jl6bFoAUml0M9QpfifFOrPnJXirH+ucBeleMfXYhhJttUgiQLV1bAQpwNZRfhADv0pFx5G+A5DwVk
	CKRIqNkKNtU+ZIQvVrwGL4rbtJrBdmzscTdNujwZgcGgwluXgBMBTmgXP7NiTmxTIsD/L8E0E3uom
	dQn0EXjSVs1Q62bdkVL4acf67slFhodl7LH6JuBLImQKOI3RfqzknXPVSCDD35NhoIwF4Zz4utYMK
	BKumt4IKmTUC4Jpirfr7jBz5YsQ2xKAETkM+bzc1HGA80+BBFCHvYOejW/U7CTfsLVXsul++RZ/7O
	qVqJYRNg==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNY-0000000Dbfc-1ZBU
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:07 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so1328955e9.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325723; x=1796930523; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIqT0r/4mBPTKqj84cRIk6QcOMmKlSiIhm2JWprLtRI=;
        b=WTGmAlH5JshXAFhQhTA1xygzZEcp555Gl0qSxMMlbb+D9RrMrWakyvYmQIhWHPWOEl
         S2jmz4CPSL9T3jqVv4kqLWBrJaZ81OQLPKVKMF0RyuuAnh7tbBtAArK0ClVl6ZRFqQoU
         /LYRNsnE+afO3uGObQeYhSQGIszY7vpfw19PUkwK+DQn/VYj5v9EKn7qcvr8n4GaF5NS
         xNdWdjf0mBkvuivrGcraE/VUpbz+y4/9nx4najxzhbcZPwB5juQe5IjMuDJ48w68MM/4
         vp7NF5ay//E6djTUGi236VYPDHClt996cE2ArJIoN6XGycTRku32iCwhdQwLLhjweghO
         BRUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325723; x=1796930523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIqT0r/4mBPTKqj84cRIk6QcOMmKlSiIhm2JWprLtRI=;
        b=garu0Fzx33k8pH2vAt4nRQ0ZSUm/75pZ5MG6z+84kvW3BFYEG7GkPgReqZ17Q6ISn0
         7VQBLUk5Q/o8bC4LY3qmypAcIN0/W18mFeJYxq6ELfPtNm5Q9Tn9O6kCT9AnNv+lx8O8
         Jw5/guYosnqKADavPzFHHyI91OmLAaSgKi0wBGisGDTi9wn9OaavjH+pxNd0lvos41hw
         9nN3tvHxLdBK2yncq3o9fpbeaFLIIPwMxEo2Ge+XAhawV+HCLuqh9AaY10pw6yOToiPx
         jwTuy102yPKgbeTJ6XFN+yYLNSr6ETS3T9px6s2m3//E8WhbQVcr26I86RN0vF8nd7qe
         4LEg==
X-Forwarded-Encrypted: i=1; AL+hErGmwQQliceio7Z6OEl2ao/rNocxBNa0E3h5zeTAF8GJ8TKuXZKrXvzPSOWyl9FuBcWaQEsfzjnX73giWhFo@lists.infradead.org
X-Gm-Message-State: APuU4Z8BjS2UyEgM4Cy33My6hYNWizyt9XFHIuSqlU/U8dGwLh5UZsVi
	ymuIr6nPDoUH0SQ9AvutKh3BfEVtMa8HzYJMrozTMdeS5EqZXX7wzoAJ/3vx66a24PM=
X-Gm-Gg: AZFdTZfmkoncNy6B+dvYJMJ2qXP82Y2eFHagJd/c1C7WPisU4NVtZPefJivEdrpUmam
	Diyi/prUtIg9LVSMD+K704g30G8pWuwSmgCKYWbo6pp4Uq1HELkkcRNVTSd40YRFxqiqSSxp8v4
	AJee56IbG0v3Bwc6nQUVk7C5oC+3degjm+DuYGz+Y8JMIE7Q3XXTK/GnWgOYZRzVj78c3dj8IAB
	nXVSup1texGuaMnyypMpg3lLMrkYdaEOF70tZSmWxFeoini2fu2b/IZvC9w512oDJB/zEV3pI5W
	yZOwBV89yPD5vcn58MRLWNE76VUWrSsKmqbjBh0fmHwmyaC9TyYSj/sFlPlqXRoeyEP1sKSWR6e
	XehTp/i2/WyHeW6MWrl8zc1LptLBS+hXpSS229xN9gcvsnTj2eUHrpz4R0hpNKsxQm2TCOlQQRP
	dhPRxePV50X0o/VwBZ7ZbyVl6/kjxa1YX2YbHJIF8evltihps8s5Jr6zxDBJNAJfnaYzA2VIe6W
	GDMY3RVWS9082PHBe7oxcmHaqDe/aF9/lXKs2m8vPHTWwFTmeKk5HhM+DluURSIuBpHOhlICdbL
	2lN3o/VnG6ACTeuYdaXFtGfbgopjYOI81cg1V0bUC8paYM3cTj0=
X-Received: by 2002:a05:600c:1d08:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bb8882bd7bmr850635755e9.28.1796325722709;
        Thu, 03 Dec 2026 11:22:02 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:01 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:47 +0100
Subject: [PATCH v2 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=k50hqgsVMBvR8tn2O3e6eMCuLoXCMvLmSKGHlcpCxKs=;
 b=uVi5mLb3pZRCLVB2ECerHSFXWDbOWezBV9Fw8rngm/uWAUn7xQT97y2FtPOmJlOvHVfpxhozf
 47GMUKLyDojD75kwD9A6xCx/bebyhFva6YTYivwOSda4sg3aD2ovTtB
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192204_607381_386CD880 
X-CRM114-Status: GOOD (  10.92  )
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

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b80ad8a..639234d2f9d4 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
