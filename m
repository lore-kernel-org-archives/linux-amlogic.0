Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F9F606A68E
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6/nJcQW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pN1hUcV5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wf2PkaLQu0niAnLV77+wLSYvYN0guPXUBIoR9WH8+MM=; b=K6/nJcQWip6JZ15hOWXisSAoQg
	Hc1mr4gKRQGL9eLkugiDr4sk/ilO+uUPnc6aZZZBE/cUvdOzDnnOi/KveHJfYxhiNZWs17zTyzEew
	nff50nhqk6uLV12i+JGovjjivFgVHKuYlkmIvNbOwDrcb/YT0KUFzswiJsfcglLTv5mrRdYWK9N/g
	LYqNMzhpkXdV2n31x9oDVnRWkT9FqnDWEtuu9/5D2Gv60PQHov3LutQaJpPF52j5ZOeoXPs/QMYgi
	5gN2DxGeS5h4MjygdWrVcKOKILn3YQd+AQTpVSKPB7/O0yKMHxJBVkfQE0IcHgZKQDRgyIQIuDJSF
	/B1NrNRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn01-0000000DWoj-1SfA;
	Wed, 16 Dec 2026 11:16:45 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzu-0000000DWcd-1wtg
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:40 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5688a6079fso28966066b.1
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419796; x=1798024596; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=pN1hUcV5B1808YNYNXS7ZwPJfvuaGN82pv5oUp3v7n+8eqDn9rBY7/fAhGpsQ8391j
         zt2Bl7pk24+7itlhMu5V6tCSfxKWQ+z64IRbtY2O2wQRIJHKuAwzbKXg9KvCRy4ISG6g
         UvQx5SDlwCNABXiVdmXoMHA8dYB4ZgCdUt8telVNdeie7tZ8eE9DGcPhzXb3FQorTaN+
         NjYOflrQORRzv+kPMtWNcqS4tmkOJ7/1eO9MdYXP+39H4Fmd5MEJEE6N4psk0/8RQVRa
         tbDYD80VLw3kY0QCQh1LluLGtKMZTJLy4tUoFlJnkCjvPCZsna/75KhFK3jfPq7kFdjU
         Cz3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419796; x=1798024596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=e9LNsxzawT2qDY1ekYQ3YINxdj0xY8EA1wVBmS1JtjFLjhMVt7LXWbEx70V4eNbToj
         xgd7GdBYDJJM7G9XaSYQZd3qd1MNIQ41n5Iz0UR/cNKv0gMmnSS1dBVn9Nif7w7JsHP7
         Jb8fbTq15C8XagP5YS14pCHMvPzaycG4Cfa4HHwq5DAjLreBISvVq3Iyz2pE3eUffVOx
         PC004NyTb2AGnwEq6uUMZU+ccTDl9iapGK6oZS5dOrhUFG0LDwak0MOlSWuISmYwz1uP
         OMHeWFldAdP4OPx8CmMox9Cqovb6ajQNVCr8rXM5l8jb8rZ+O59oTpIGtR1vReufmok0
         35Pg==
X-Forwarded-Encrypted: i=1; AL+hErF+FBYyxHBGcenB9ZsaKrMscCWw+3phoVHhkT1UJ91PZrkZbh/NZEMVeAUZwwJX9eiFGIoVrybMkk7sMt9U@lists.infradead.org
X-Gm-Message-State: AB4q+uEwpvc3Lpjbwfs2Z4YPJRHKbm/M0fDERN5JGhqEDsC75rdgWTBf
	4sKHCDBEv+r4FXREf/JScn1w6RLPU5Dm5vdNQR3IIMx37vnmX5062wCFb6sQd0Hpt5g=
X-Gm-Gg: AZFdTZeNhkNuRUcn3tOkQ1sKq3JFdjmAJRG5keyE+yTuFCjWiZzHnbKa58uFCNR/We1
	i+LWxmgIaLRmS16FPWMBgpCTbmCz+eVtIBog/qhqKCXW4ZxxpwOIvu9XHsw8w3HzbsULgdJgJgv
	c4wv7qj3SfZqurMJzWWsTr5/j7YEOd6cpcg/4e7bRk90M+1MiHKkI9e0bj0nv+w769ShofnJPkZ
	3BpuBBPT+rtGfvxDeUmTtRQG5/XvdFhcM9Da9hLLWOOTtta2tf1ycTQJFmSG7UPZ+0qdvCFQhhb
	TLstD4uW/rElbEk1Cn5ZXoYbDjfJQqhIHoBbHYK3uZuZNsalskEEpmODukrvEGLg65TyzklXFkL
	XPqWArh6o8HhozS13L2qyajM3KiLEgzOCYMWWm/9ZEEDNnn7fB1i7TTRS2JxTvuHYgx7meTOVlx
	tpXx/sntCsyrj9FkdLopjEM7Nq0p6Lmww/CMzaX1dIhwfx3AtsAhXAQG3RaEnHAgBlMjDT091P+
	G6of0kIi9r38O+AHjHNT9fsMhLEAZ6Fp1TCvp8OUzWN6dS9CqinmhALSxQbGHvyrfSEnVziwnwE
	/zUVVc8/wo/r7KvABepEcOOfsOXCPWE3HzVQnO1HRb3BAONnQtGRDHEooY4vSgwEDFEP
X-Received: by 2002:a17:907:1907:b0:c52:4a90:fb91 with SMTP id a640c23a62f3a-c5674bb5c22mr151459966b.11.1797419796108;
        Wed, 16 Dec 2026 03:16:36 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:35 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:23 +0100
Subject: [PATCH v6 5/7] ASoC: meson: aiu: add I2S Capture DAI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-audin-v6-5-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1482; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=KsaDhybMkLGTxWiiF5S/+IFh0Ltf4+5Cw0KRez9dhy4=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdxclw7dKjzCsEh+us2tyF31NvmHWVIX2edmt/l8P
 ejuOP9uRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayx5GR4Z93XaL29Wu36yqU
 vJq6H93+o3baOm1LvOH8y2ueBt85/YLhr8iy1ov9j2Z+vqW3dKa/0EvZlZ3Pc6zetIWJSR68sGD
 TWxYA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031638_602371_77FF73C2 
X-CRM114-Status: GOOD (  10.64  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add capture stream to CPU_I2S_ENCODER making it able to handle both
playback and capture streams. Captured data is formatted from
"audin-formatter-i2s" widget, buffered from "audin-fifo" into an internal
FIFO and then bulk transmitted into RAM when the FIFO is full.

As for the naming of the stream "I2S Encoder" is kept as base following
the same pattern used for the playback stream and with the goal to minimize
changes.

Supported format for capture is currently limited to S16_LE because it's
the only one that has been tested. According to the manual also S24_LE
should be supported, but this is kept as follow-up.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/aiu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/meson/aiu.c b/sound/soc/meson/aiu.c
index cc890579487a..7be288cbdec6 100644
--- a/sound/soc/meson/aiu.c
+++ b/sound/soc/meson/aiu.c
@@ -153,6 +153,13 @@ static struct snd_soc_dai_driver aiu_cpu_dai_drv[] = {
 			.rates = SNDRV_PCM_RATE_8000_192000,
 			.formats = AIU_FORMATS,
 		},
+		.capture = {
+			.stream_name = "I2S Encoder Capture",
+			.channels_min = 2,
+			.channels_max = 2,
+			.rates = SNDRV_PCM_RATE_8000_192000,
+			.formats = SNDRV_PCM_FMTBIT_S16_LE,
+		},
 		.ops = &aiu_encoder_i2s_dai_ops,
 		.symmetric_rate = 1,
 	},

-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
