Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99F2606A699
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LTHLhJ7C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CD3Qm+m0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LxBv8kOe5z690PkfM3UssMUs3UyUtZKpg0zcJ5mlwhw=; b=LTHLhJ7CH7v1fWhstqRLR/crDD
	69VrzrgCbqp38W1w6aZyDeGzKPQcodjnBiTyVpNrkouGONVacSoy+6sNFy0y+b09qeZlnfe+3fKqH
	Yg+MrMdTutBtX8bYCvItz9WuAJu3vKN5cwn5O9p/XEyTU8ISUMe5i8WbeK+CiEGMU9tIr9QUsqwps
	IeCna570X01g1cgTN+aRz889OssYRoAnqoKJtRWVh4GZfSKIzg1J8d+6VNEd7QVaHLe4zWThkjTBh
	jawsugm1SDOQvmsKQxg5cpCoE69BivD1A0lUkYw6PaLIcj1fU83em6z0jvw2JPggCAyq92m2ZvzV7
	oT4XSThA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxD-0000000Fshl-0biE;
	Thu, 03 Dec 2026 19:58:55 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwx-0000000FsSV-0YAj
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:40 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso188228f8f.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327917; x=1796932717; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
        b=CD3Qm+m0U053WpKfScQXE6nXsfN33EsOflLV3/G53qOsRWhunLlMTztnmNTNG8wGCp
         cHWo3dHxWmHIJLyWPGIV82WcrLQ4ZZaqETWIhjOOgCjQF+gOTqgssCybM/YGd+/KqRVo
         eSj2m/uYt1v4URNIpUxixWMIbiniSY4awFXySDzPNy1/xyfKD+OA763dP0boX6ai0Cc6
         CW3lzr655YXqcTyQ9yWq1J+NDpa1hFItLpIVqfr0EvjmBd0rH9igyzSH07LXialoy8MX
         /Bfush91A00QtSAL50bot4dr1DkH7uVZ7A2YSjLys9JDmNS7ZwnG0CadHbBftn6IPbUR
         C5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327917; x=1796932717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
        b=yNrzAAIJ3D28+ST1Aj6GLrPBq1U+cMHPauIH/oU/+uGh1FrHquXpWmt6SZvQ36887U
         vSZdiODdvjCkR4lyrQWKMSFDPaDFudE0kwRS0PuFVtUl754VKlQm5ov86DOqJPkY7005
         NZiBEVkjN+wzssQDz16o9wVjq/1mvLSLGYpHCTXvnWfPouf58mKGOm9jE+YgnpK7bgcm
         xaP9tZRRievCS6jTg0OML4EXFP1srzm7L6duu3AkbbF9j2csE46hm/uMQ2TOmYG0Ozsv
         Iurm6aTxoW184gMAry2EOkTHG2kfQEm+7/D0bKk0vnFWAj6O8XKplXeRj8JXbL5Hst/o
         Qkpw==
X-Forwarded-Encrypted: i=1; AL+hErGAUvn3ktE/dPLxPy2eLgMZ0AwAuDIGV6Iwe3EjdWEAkZWDdlOgI7/pFrR/0U1ijL6X7bdiMReTttCgfGua@lists.infradead.org
X-Gm-Message-State: APuU4Z+DmCpdCdvaf/Fsj7/NTZ9Sbs7YDWojv9EZ1W49GqLkVxKPHnnR
	5Ol0fx/Owab92YIUrd0Dm+bBU/feL/aXv2OXJGLXt5Xcuci7RiWdX2WrNWA9YXwVO8U=
X-Gm-Gg: AZFdTZfiY/tJkTMrgGjVclCUE7g/KSlTkPCA5CXjFPajiPdBEK9HcbtP1cD97C+0am/
	QsLTrbpDHeejWsDcKFwlx2zZ3zNSDUkfU6x7dFklQSV6BmnIOvBj/Zsmr//cBL6wYlQsiD5GMXt
	QDY4tukihq1CBUw44vRbudYofibwPDPOrKAIPUBdR94Qhc97RKL8NQRMwnwdkJM6jFvwauA3YnV
	mXtqAZDXNqlz+tNBpfakCn52s2VVHBxbyhahhYsbQklvKiW4eGkIG5Vbt5DYq/A0RBwcUHV+y3r
	rcQ425h97f+pr93gUeIKO2zL18m8p2WuJfYWC4unTcbu3OFsfIDYnnhGSYRzs40WXvKVCNBUelK
	XbbTAA88t5pMuUeMNBSSq0YfQ3Tiarvl/T1hZ/5aEgK5cog/likeaWUxvHBcUArG3vy8r2Mmhe1
	5J7nZ6f7ED2oiUHOkmFYc82jRTzqK9vYeWSIEE+9huDLHWV/J4PMr76fNMJjyIVlNKpAt6kb0cH
	Hg3ag8d1uH185YrLlgHGfrZF5jsi+qDcgYnAq95DBYXvRBlYA8PcQNni/vuw5zga/0+vtNTFdJh
	eU5TUznWphNEBr9hfyZE0bD8zkPMXQKLM0ov6puaobcW6X7rIDM=
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr835833205e9.31.1796327917040;
        Thu, 03 Dec 2026 11:58:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:36 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:53 +0100
Subject: [PATCH v3 5/9] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v3-5-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=JAb33H75b6b+z2zFEbe1VqdbVRYbU+PBnxiKF8aXqcE=;
 b=k+fVRvg0Wcqr+v4SYgsiOsWJeQshJ9l/QYmp1Tlm2HJ14zBjoLQ+w3uhLWZ0qjg/aVW6vUzlx
 I/zIP0WoN3kDQYvB57hJ5EbhWfho9MLiCV384wCXYtRoa/aTXaNYW3v
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115839_239231_135C061E 
X-CRM114-Status: UNSURE (   9.70  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 1698aaecee88..f52eefdd19cc 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -571,7 +571,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
